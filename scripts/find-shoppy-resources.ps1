# ==============================================================================
# Script: find-shoppy-resources.ps1
# Description: Searches ALL 17 AWS regions for any resources with 'shoppy' or 'shopyyy' or 'shop'
# ==============================================================================

Write-Host "Searching all AWS regions for 'shoppy' / 'shopyyy' / 'shop' resources..." -ForegroundColor Cyan

$regions = aws ec2 describe-regions --query "Regions[*].RegionName" --output json 2>$null | ConvertFrom-Json
if (-not $regions) {
    $regions = @("us-east-1", "us-east-2", "us-west-1", "us-west-2", "ap-south-1", "eu-west-1", "eu-central-1")
}

$foundCount = 0

# 1. Global S3 Buckets
Write-Host "`nChecking S3 Buckets (Global)..." -ForegroundColor Gray
$s3 = aws s3api list-buckets --query "Buckets[*].Name" --output json 2>$null | ConvertFrom-Json
foreach ($b in $s3) {
    if ($b -match "shop") {
        Write-Host "[GLOBAL] S3 Bucket Found: $b" -ForegroundColor Green
        $foundCount++
    }
}

# 2. Global IAM Roles & Policies
Write-Host "Checking IAM Roles & Policies (Global)..." -ForegroundColor Gray
$iamRoles = aws iam list-roles --query "Roles[*].RoleName" --output json 2>$null | ConvertFrom-Json
foreach ($r in $iamRoles) {
    if ($r -match "shop") {
        Write-Host "[GLOBAL] IAM Role Found: $r" -ForegroundColor Green
        $foundCount++
    }
}

# 3. Regional Services across all regions
foreach ($reg in $regions) {
    Write-Host "Scanning region: $reg..." -ForegroundColor Gray

    # Tagged Resources
    $tagged = aws resourcegroupstaggingapi get-resources --region $reg --output json 2>$null | ConvertFrom-Json
    if ($tagged -and $tagged.ResourceTagMappingList) {
        foreach ($res in $tagged.ResourceTagMappingList) {
            $tagVals = ($res.Tags | ForEach-Object { $_.Value }) -join " "
            if ($res.ResourceARN -match "shop" -or $tagVals -match "shop") {
                Write-Host "[$reg] Tagged Resource: $($res.ResourceARN)" -ForegroundColor Green
                $foundCount++
            }
        }
    }

    # ECR Repositories
    $ecr = aws ecr describe-repositories --region $reg --query "repositories[*].repositoryName" --output json 2>$null | ConvertFrom-Json
    foreach ($repo in $ecr) {
        if ($repo -match "shop") {
            Write-Host "[$reg] ECR Repository: $repo" -ForegroundColor Green
            $foundCount++
        }
    }

    # ECS Clusters
    $ecs = aws ecs list-clusters --region $reg --query "clusterArns" --output json 2>$null | ConvertFrom-Json
    foreach ($cluster in $ecs) {
        if ($cluster -match "shop") {
            Write-Host "[$reg] ECS Cluster: $cluster" -ForegroundColor Green
            $foundCount++
        }
    }

    # EKS Clusters
    $eks = aws eks list-clusters --region $reg --query "clusters" --output json 2>$null | ConvertFrom-Json
    foreach ($cl in $eks) {
        if ($cl -match "shop") {
            Write-Host "[$reg] EKS Cluster: $cl" -ForegroundColor Green
            $foundCount++
        }
    }

    # Load Balancers
    $albs = aws elbv2 describe-load-balancers --region $reg --query "LoadBalancers[*].LoadBalancerName" --output json 2>$null | ConvertFrom-Json
    foreach ($alb in $albs) {
        if ($alb -match "shop") {
            Write-Host "[$reg] Load Balancer: $alb" -ForegroundColor Green
            $foundCount++
        }
    }

    # Secrets Manager
    $secrets = aws secretsmanager list-secrets --region $reg --query "SecretList[*].Name" --output json 2>$null | ConvertFrom-Json
    foreach ($sec in $secrets) {
        if ($sec -match "shop") {
            Write-Host "[$reg] Secret: $sec" -ForegroundColor Green
            $foundCount++
        }
    }

    # CloudWatch Log Groups
    $logs = aws logs describe-log-groups --region $reg --query "logGroups[*].logGroupName" --output json 2>$null | ConvertFrom-Json
    foreach ($lg in $logs) {
        if ($lg -match "shop") {
            Write-Host "[$reg] CloudWatch Log Group: $lg" -ForegroundColor Green
            $foundCount++
        }
    }

    # Target Groups
    $tgs = aws elbv2 describe-target-groups --region $reg --query "TargetGroups[*].TargetGroupName" --output json 2>$null | ConvertFrom-Json
    foreach ($tg in $tgs) {
        if ($tg -match "shop") {
            Write-Host "[$reg] Target Group: $tg" -ForegroundColor Green
            $foundCount++
        }
    }
}

Write-Host "`n--------------------------------------------------" -ForegroundColor Green
if ($foundCount -gt 0) {
    Write-Host "Total 'shoppy' / 'shopyyy' / 'shop' resources found: $foundCount" -ForegroundColor Green
} else {
    Write-Host "No 'shoppy' / 'shopyyy' / 'shop' named resources found anywhere in AWS." -ForegroundColor Yellow
}
Write-Host "--------------------------------------------------" -ForegroundColor Green
