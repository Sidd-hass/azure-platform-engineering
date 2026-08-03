# ArgoCD GitOps Architecture

This directory defines the GitOps configuration for the Azure Platform.

## Files
- **`namespace.yaml`**: Namespace definition for ArgoCD.
- **`argocd-app-of-apps.yaml`**: Root App-of-Apps manifest implementing the GitOps pattern.
- **`applications.yaml`**: ArgoCD Application resources managing database, monitoring, and workload services.