resource "azurerm_container_registry" "this" {
  name                = var.acr_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.sku
  admin_enabled       = var.admin_enabled
  tags                = var.tags
}

resource "azurerm_role_assignment" "acr_pull" {
  count                            = var.attach_to_aks_principal_id != null ? 1 : 0
  scope                            = azurerm_container_registry.this.id
  role_definition_name             = "AcrPull"
  principal_id                     = var.attach_to_aks_principal_id
  skip_service_principal_aad_check = true
}