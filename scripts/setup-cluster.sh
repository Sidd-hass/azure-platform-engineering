#!/usr/bin/env bash
set -e

RESOURCE_GROUP=${1:-"rg-azure-platform-dev"}
CLUSTER_NAME=${2:-"aks-azure-platform-dev"}

echo "=== Getting AKS Credentials ==="
az aks get-credentials --resource-group "$RESOURCE_GROUP" --name "$CLUSTER_NAME" --overwrite-existing

echo "=== Applying ArgoCD Namespace ==="
kubectl apply -f ../kubenetes/argocd/namespace.yaml

echo "=== Installing ArgoCD Core ==="
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

echo "=== Applying App-of-Apps ==="
kubectl apply -f ../kubenetes/argocd/argocd-app-of-apps.yaml

echo "=== Setup Completed Successfully ==="
