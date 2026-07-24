resource "azurerm_resource_group" "backend" {
  name     = var.azurerm_resource_group
  location = var.location

}

resource "azurerm_storage_account" "backend" {
    name   = "stsid" + random_string.default.result
    resource_group_name = azurerm_resource_group.backend.name
    location = azurerm_resource_group.backend.location
    account_tier = "Standard"
    account_replication_type = "LRS"
    
}