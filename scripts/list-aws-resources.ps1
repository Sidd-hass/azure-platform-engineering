param(
    [switch]$AllRegions = $true,
    [string]$Region = "us-east-1"
)

# ==============================================================================
# Script: list-aws-resources.ps1
# Description: Performs Global or Single-Region AWS Resource Scanning
# ==============================================================================

Write-Host "Checking AWS CLI authentication status..." -ForegroundColor Cyan

$identity = aws sts get-caller-identity --output json 2>$null | ConvertFrom-Json
if (-not $identity) {
    Write-Host "Not authenticated in AWS CLI. Please run 'aws configure' or set credentials." -ForegroundColor Red
    exit 1
}

Write-Host "--------------------------------------------------" -ForegroundColor Green
Write-Host "AWS Account ID: $($identity.Account)" -ForegroundColor Green
Write-Host "ARN / User:     $($identity.Arn)" -ForegroundColor Green
Write-Host "--------------------------------------------------" -ForegroundColor Green

if ($AllRegions) {
    Write-Host "`n[GLOBAL SCAN] Fetching all active AWS regions..." -ForegroundColor Cyan
    $regionsList = (aws ec2 describe-regions --query "Regions[*].RegionName" --output json 2>$null | ConvertFrom-Json)
    if (-not $regionsList) {
        $regionsList = @("us-east-1", "us-east-2", "us-west-1", "us-west-2", "ap-south-1", "eu-west-1", "eu-central-1")
    }
} else {
    $regionsList = @($Region)
}

Write-Host "`n1. Scanning S3 Buckets (Global Service)..." -ForegroundColor Cyan
$s3 = aws s3api list-buckets --query "Buckets[*].{Name:Name,CreationDate:CreationDate}" --output json 2>$null | ConvertFrom-Json
if ($s3 -and $s3.Count -gt 0) {
    Write-Host "Found $($s3.Count) S3 bucket(s):" -ForegroundColor Green
    $s3 | Format-Table -AutoSize
} else {
    Write-Host "No S3 buckets found." -ForegroundColor Yellow
}

Write-Host "`n2. Scanning Active Resources Across AWS Regions ($($regionsList.Count) region(s))..." -ForegroundColor Cyan
$allFoundResources = [System.Collections.Generic.List[PSCustomObject]]::new()

foreach ($r in $regionsList) {
    # 1. Resource Groups Tagging API query
    $tagged = aws resourcegroupstaggingapi get-resources --region $r --output json 2>$null | ConvertFrom-Json
    if ($tagged -and $tagged.ResourceTagMappingList) {
        foreach ($res in $tagged.ResourceTagMappingList) {
            $arn = $res.ResourceARN
            
            # Filter out deleted/INACTIVE ECS clusters lingering in Tagging API cache
            if ($arn -like "*:cluster/*") {
                $clusterName = ($arn -split "/")[-1]
                $ecsStatus = (aws ecs describe-clusters --clusters $clusterName --region $r --query "clusters[0].status" --output text 2>$null)
                if ($ecsStatus -eq "INACTIVE" -or -not $ecsStatus) {
                    continue # Skip deleted cluster
                }
            }

            $tagStr = ($res.Tags | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join "; "
            $allFoundResources.Add([PSCustomObject]@{
                Region = $r
                Type   = ($arn -split ":")[2]
                ARN    = $arn
                Tags   = $tagStr
            })
        }
    }
    
    # 2. Check EC2 instances
    $ec2 = aws ec2 describe-instances --region $r --query "Reservations[*].Instances[?State.Name!='terminated'].{Id:InstanceId,Type:InstanceType,State:State.Name}" --output json 2>$null | ConvertFrom-Json
    if ($ec2 -and $ec2.Count -gt 0) {
        foreach ($inst in $ec2) {
            if (-not ($allFoundResources | Where-Object { $_.ARN -like "*$($inst.Id)*" })) {
                $allFoundResources.Add([PSCustomObject]@{
                    Region = $r
                    Type   = "ec2:instance"
                    ARN    = "$($inst.Id) ($($inst.Type) / $($inst.State))"
                    Tags   = "-"
                })
            }
        }
    }
}

Write-Host "`n--------------------------------------------------" -ForegroundColor Green
if ($allFoundResources.Count -gt 0) {
    Write-Host "GLOBAL RESOURCE SUMMARY: Found $($allFoundResources.Count) active resource(s):`n" -ForegroundColor Green
    $allFoundResources | Format-Table -AutoSize
} else {
    Write-Host "GLOBAL RESOURCE SUMMARY: 0 active regional resources found across all scanned regions." -ForegroundColor Yellow
}
Write-Host "--------------------------------------------------" -ForegroundColor Green
