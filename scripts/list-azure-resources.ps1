param(
    [string]$ResourceGroup = "",
    [string]$ResourceType = ""
)

# ==============================================================================
# Script: list-azure-resources.ps1
# Description: Lists all active resources across your Azure subscription
# ==============================================================================

# Ensure user is logged in to Azure CLI
Write-Host "Checking Azure CLI authentication status..." -ForegroundColor Cyan

$account = az account show --output json 2>$null | ConvertFrom-Json
if (-not $account) {
    Write-Host "Not logged in to Azure CLI. Please log in first..." -ForegroundColor Yellow
    az login
    $account = az account show --output json | ConvertFrom-Json
}

Write-Host "--------------------------------------------------" -ForegroundColor Green
Write-Host "Current Subscription: $($account.name) ($($account.id))" -ForegroundColor Green
Write-Host "Tenant ID:           $($account.tenantId)" -ForegroundColor Green
Write-Host "--------------------------------------------------" -ForegroundColor Green

Write-Host "`nFetching Azure resources..." -ForegroundColor Cyan

# Query resources using Azure CLI
if ($ResourceGroup -and $ResourceType) {
    $resources = az resource list --resource-group $ResourceGroup --resource-type $ResourceType --output json | ConvertFrom-Json
} elseif ($ResourceGroup) {
    $resources = az resource list --resource-group $ResourceGroup --output json | ConvertFrom-Json
} elseif ($ResourceType) {
    $resources = az resource list --resource-type $ResourceType --output json | ConvertFrom-Json
} else {
    $resources = az resource list --output json | ConvertFrom-Json
}

if (-not $resources -or $resources.Count -eq 0) {
    Write-Host "No resources found in subscription '$($account.name)' matching criteria." -ForegroundColor Yellow
    exit 0
}

Write-Host "Found $($resources.Count) resource(s):`n" -ForegroundColor Green

# Format and display resource table
$formattedResources = $resources | Select-Object `
    @{Name="Name"; Expression={$_.name}}, `
    @{Name="Type"; Expression={$_.type}}, `
    @{Name="ResourceGroup"; Expression={$_.resourceGroup}}, `
    @{Name="Location"; Expression={$_.location}}, `
    @{Name="ProvisioningState"; Expression={$_.provisioningState}}

$formattedResources | Format-Table -AutoSize
