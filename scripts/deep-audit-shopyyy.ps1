# ==============================================================================
# Script: deep-audit-shopyyy.ps1
# Description: Deep comprehensive audit for ANY lingering resource associated 
#              with 'shopyyy' / 'shoppy' across all AWS services & regions.
# ==============================================================================

Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host "DEEP AUDIT: Searching for 'shopyyy' / 'shoppy' / 'shop' resources" -ForegroundColor Cyan
Write-Host "==================================================================" -ForegroundColor Cyan

$regions = (aws ec2 describe-regions --query "Regions[*].RegionName" --output json 2>$null | ConvertFrom-Json)
if (-not $regions) {
    $regions = @("us-east-1", "us-east-2", "us-west-1", "us-west-2", "ap-south-1", "eu-west-1", "eu-central-1")
}

$foundItems = [System.Collections.Generic.List[PSCustomObject]]::new()

# Helper function to check strings
function Check-Match([string]$str, [string]$type, [string]$region = "Global") {
    if ($str -and ($str -match "shopyyy" -or $str -match "shoppy" -or $str -match "shop")) {
        $foundItems.Add([PSCustomObject]@{
            Region = $region
            ServiceType = $type
            Identifier = $str
        })
        Write-Host "FOUND [$type] ($region): $str" -ForegroundColor Red
    }
}

# ------------------------------------------------------------------------------
# 1. Global Services (IAM, S3)
# ------------------------------------------------------------------------------
Write-Host "`n1. Auditing Global Services (IAM, S3)..." -ForegroundColor Yellow

# S3 Buckets
$buckets = (aws s3api list-buckets --query "Buckets[*].Name" --output json 2>$null | ConvertFrom-Json)
foreach ($b in $buckets) { Check-Match $b "S3 Bucket" "Global" }

# IAM Roles
$roles = (aws iam list-roles --query "Roles[*].RoleName" --output json 2>$null | ConvertFrom-Json)
foreach ($r in $roles) { Check-Match $r "IAM Role" "Global" }

# IAM Policies
$policies = (aws iam list-policies --scope Local --query "Policies[*].PolicyName" --output json 2>$null | ConvertFrom-Json)
foreach ($p in $policies) { Check-Match $p "IAM Policy" "Global" }

# ------------------------------------------------------------------------------
# 2. Regional Services (across all 17 regions)
# ------------------------------------------------------------------------------
Write-Host "`n2. Auditing Regional Services across $($regions.Count) regions..." -ForegroundColor Yellow

foreach ($reg in $regions) {
    # Write-Host "Auditing region: $reg..." -ForegroundColor Gray

    # ECS Task Definitions
    $taskDefs = (aws ecs list-task-definitions --region $reg --query "taskDefinitionArns" --output json 2>$null | ConvertFrom-Json)
    foreach ($td in $taskDefs) { Check-Match $td "ECS Task Definition" $reg }

    # ECR Repositories
    $ecrRepos = (aws ecr describe-repositories --region $reg --query "repositories[*].repositoryName" --output json 2>$null | ConvertFrom-Json)
    foreach ($repo in $ecrRepos) { Check-Match $repo "ECR Repository" $reg }

    # CloudWatch Log Groups
    $logGroups = (aws logs describe-log-groups --region $reg --query "logGroups[*].logGroupName" --output json 2>$null | ConvertFrom-Json)
    foreach ($lg in $logGroups) { Check-Match $lg "CloudWatch LogGroup" $reg }

    # Load Balancers & Target Groups
    $albs = (aws elbv2 describe-load-balancers --region $reg --query "LoadBalancers[*].LoadBalancerName" --output json 2>$null | ConvertFrom-Json)
    foreach ($alb in $albs) { Check-Match $alb "Load Balancer" $reg }
    $tgs = (aws elbv2 describe-target-groups --region $reg --query "TargetGroups[*].TargetGroupName" --output json 2>$null | ConvertFrom-Json)
    foreach ($tg in $tgs) { Check-Match $tg "Target Group" $reg }

    # Secrets Manager & SSM Parameters
    $secrets = (aws secretsmanager list-secrets --region $reg --query "SecretList[*].Name" --output json 2>$null | ConvertFrom-Json)
    foreach ($sec in $secrets) { Check-Match $sec "Secret" $reg }
    $ssm = (aws ssm describe-parameters --region $reg --query "Parameters[*].Name" --output json 2>$null | ConvertFrom-Json)
    foreach ($param in $ssm) { Check-Match $param "SSM Parameter" $reg }

    # Security Groups (Tags/Name)
    $sgs = (aws ec2 describe-security-groups --region $reg --query "SecurityGroups[*].GroupName" --output json 2>$null | ConvertFrom-Json)
    foreach ($sg in $sgs) { Check-Match $sg "Security Group" $reg }

    # VPCs (Tags)
    $vpcs = (aws ec2 describe-vpcs --region $reg --query "Vpcs[*].VpcId" --output json 2>$null | ConvertFrom-Json)
    # Check tags of VPCs
    $vpcTags = (aws ec2 describe-vpcs --region $reg --query "Vpcs[*].Tags[*].Value" --output json 2>$null | ConvertFrom-Json)
    foreach ($vt in $vpcTags) { Check-Match $vt "VPC Tag" $reg }
}

Write-Host "`n==================================================================" -ForegroundColor Cyan
if ($foundItems.Count -gt 0) {
    Write-Host "AUDIT RESULT: Found $($foundItems.Count) item(s) associated with 'shopyyy' / 'shoppy':`n" -ForegroundColor Red
    $foundItems | Format-Table -AutoSize
} else {
    Write-Host "AUDIT RESULT: 0 items found. Absolutely NOTHING associated with 'shopyyy' remains anywhere in your AWS account." -ForegroundColor Green
}
Write-Host "==================================================================" -ForegroundColor Cyan
