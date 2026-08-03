# Azure Platform Engineering Documentation

Welcome to the documentation for **Azure Platform Engineering**.

## Key Guides
- **Infrastructure Guide**: See [`terraform/modules/README.md`](../terraform/modules/README.md) for details on Terraform modules (`resource-group`, `network`, `nsg`, `aks`, `acr`, `keyvault`).
- **GitOps & Platform Guide**: See [`kubenetes/argocd/README.md`](../kubenetes/argocd/README.md) for ArgoCD App-of-Apps design.
- **Database HA & Backup**: See [`kubenetes/cloudnativepg/README.md`](../kubenetes/cloudnativepg/README.md) for PostgreSQL specifications.
- **Observability Stack**: See [`kubenetes/monitoring/README.md`](../kubenetes/monitoring/README.md) for Prometheus, Grafana, OpenTelemetry, and Loki settings.
- **AI Agent Service**: See [`ai-agent/README.md`](../ai-agent/README.md) for MCP and SQL Assistant setup.