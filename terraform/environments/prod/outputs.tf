output "resource_group_name" {
  description = "Resource Group Name"
  value       = module.resource_group.name
}

output "vnet_id" {
  description = "Virtual Network ID"
  value       = module.network.vnet_id
}

output "aks_cluster_id" {
  description = "AKS Cluster ID"
  value       = module.aks.cluster_id
}

output "aks_cluster_name" {
  description = "AKS Cluster Name"
  value       = module.aks.cluster_name
}

output "acr_name" {
  description = "Azure Container Registry Name"
  value       = module.acr.name
}

output "acr_login_server" {
  description = "Azure Container Registry Login Server"
  value       = module.acr.login_server
}

output "key_vault_id" {
  description = "Key Vault ID"
  value       = module.key_vault.id
}

output "key_vault_uri" {
  description = "Key Vault URI"
  value       = module.key_vault.vault_uri
}
