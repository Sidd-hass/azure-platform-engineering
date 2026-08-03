# Setup AKS Cluster GitOps and ArgoCD
param (
    [string]$ResourceGroupName = "rg-azure-platform-dev",
    [string]$ClusterName = "aks-azure-platform-dev"
)

Write-Host "Fetching AKS credentials..." -ForegroundColor Green
az aks get-credentials --resource-group $ResourceGroupName --name $ClusterName --overwrite-existing

Write-Host "Creating ArgoCD namespace..." -ForegroundColor Green
kubectl apply -f ../kubenetes/argocd/namespace.yaml

Write-Host "Installing ArgoCD core controller..." -ForegroundColor Green
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

Write-Host "Deploying Root App-of-Apps..." -ForegroundColor Green
kubectl apply -f ../kubenetes/argocd/argocd-app-of-apps.yaml

Write-Host "ArgoCD and GitOps platform deployment initialized successfully!" -ForegroundColor Cyan
