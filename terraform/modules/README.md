# Terraform Modules Reference

This directory contains modular HCL code for building standardized infrastructure components on Azure.

## Modules Summary

1. **`resource-group`**: Provision Azure Resource Groups with environment-specific tagging.
2. **`network`**: Creates Virtual Network (VNet) with isolated subnets for AKS worker nodes, CloudNativePG database clusters, and Private Endpoints.
3. **`nsg`**: Sets up Network Security Groups (NSGs) and binds them to subnets.
4. **`aks`**: Deploys Azure Kubernetes Service (AKS) with system node pools and Managed Identity.
5. **`acr`**: Deploys Azure Container Registry (ACR) and grants `AcrPull` permissions to the AKS managed identity.
6. **`keyvault`**: Creates Azure Key Vault with soft-delete, purge protection, and RBAC authorization support.
