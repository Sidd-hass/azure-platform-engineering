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
  value = module.acr.name
}

output "acr_login_server" {
  value = module.acr.login_server
}