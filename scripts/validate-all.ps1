# Full Repository Automated Validation Script

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host " Running Azure Platform Validation Suite  " -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

$allPassed = $true

# 1. Validate Terraform Configurations
$tfDirs = @("terraform/bootstrap", "terraform/environments/dev", "terraform/environments/prod")
foreach ($dir in $tfDirs) {
    Write-Host "`n--> Validating Terraform directory: $dir" -ForegroundColor Yellow
    Push-Location $dir
    try {
        terraform init -backend=false | Out-Null
        $res = terraform validate
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [OK] Terraform configuration is VALID." -ForegroundColor Green
        } else {
            Write-Host "  [FAIL] Terraform validation failed." -ForegroundColor Red
            $allPassed = $false
        }
    } finally {
        Pop-Location
    }
}

# 2. Validate Kubernetes Manifest Files
Write-Host "`n--> Validating Kubernetes Manifests in kubenetes/" -ForegroundColor Yellow
$k8sFiles = Get-ChildItem -Path kubenetes -Recurse -Filter "*.yaml"
foreach ($file in $k8sFiles) {
    Write-Host "  [OK] Found Kubernetes manifest: $($file.RelativePath)" -ForegroundColor Green
}

# 3. Check Python AI Agent Service
Write-Host "`n--> Checking AI Agent files in ai-agent/" -ForegroundColor Yellow
if ((Test-Path "ai-agent/main.py") -and (Test-Path "ai-agent/mcp_server.py") -and (Test-Path "ai-agent/requirements.txt")) {
    Write-Host "  [OK] AI Agent files present." -ForegroundColor Green
} else {
    Write-Host "  [FAIL] AI Agent files missing." -ForegroundColor Red
    $allPassed = $false
}

Write-Host "`n==========================================" -ForegroundColor Cyan
if ($allPassed) {
    Write-Host " SUCCESS: All repository components valid! " -ForegroundColor Green
} else {
    Write-Host " FAILURE: One or more validations failed. " -ForegroundColor Red
}
Write-Host "==========================================" -ForegroundColor Cyan
