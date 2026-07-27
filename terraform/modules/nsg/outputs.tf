output "aks_nsg_id" {
  description = "ID of the AKS NSG"
  value       = azurerm_network_security_group.aks.id
}

output "database_nsg_id" {
  description = "ID of the Database NSG"
  value       = azurerm_network_security_group.database.id
}

output "private_endpoint_nsg_id" {
  description = "ID of the Private Endpoint NSG"
  value       = azurerm_network_security_group.private_endpoints.id
}
