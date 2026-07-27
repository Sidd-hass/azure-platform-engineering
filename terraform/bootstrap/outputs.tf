output "storage_account_name" {
  description = "Name of the terraform state storage account"
  value       = azurerm_storage_account.backend.name
}

output "resource_group_name" {
  description = "Name of the terraform state resource group "
  value       = azurerm_resource_group.backend.name
}

output "container_name" {
  description = "Name of the terraform state blob container"
  value       = azurerm_storage_container.tfstate.name
}