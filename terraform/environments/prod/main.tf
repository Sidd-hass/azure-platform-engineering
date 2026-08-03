locals {
  tags = {
    environment = var.environment
    managed_by  = "terraform"
    project     = "azure-platform-engineering"
  }
}

module "resource_group" {
  source = "../../modules/resource-group"

  name     = var.resource_group_name
  location = var.location
  tags     = local.tags
}

module "network" {
  source = "../../modules/network"

  vnet_name           = var.vnet_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  vnet_address_space  = var.vnet_address_space

  aks_subnet_address_prefix              = var.aks_subnet_address_prefix
  database_subnet_address_prefix         = var.database_subnet_address_prefix
  private_endpoint_subnet_address_prefix = var.private_endpoint_subnet_address_prefix

  tags = local.tags
}

module "nsg" {
  source = "../../modules/nsg"

  resource_group_name        = module.resource_group.name
  location                   = module.resource_group.location
  aks_subnet_id              = module.network.aks_subnet_id
  database_subnet_id         = module.network.database_subnet_id
  private_endpoint_subnet_id = module.network.private_endpoint_subnet_id

  tags = local.tags
}

module "aks" {
  source = "../../modules/aks"

  cluster_name        = var.aks_cluster_name
  dns_prefix          = var.aks_dns_prefix
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  kubernetes_version  = var.aks_kubernetes_version
  system_node_count   = var.aks_system_node_count
  system_node_vm_size = var.aks_system_node_vm_size
  vnet_subnet_id      = module.network.aks_subnet_id

  tags = local.tags
}

module "acr" {
  source                     = "../../modules/acr"
  acr_name                   = var.acr_name
  resource_group_name        = module.resource_group.name
  location                   = module.resource_group.location
  sku                        = var.acr_sku
  admin_enabled              = var.acr_admin_enabled
  attach_to_aks_principal_id = module.aks.principal_id
  tags                       = local.tags
}

module "key_vault" {
  source                    = "../../modules/keyvault"
  key_vault_name            = var.key_vault_name
  resource_group_name       = module.resource_group.name
  location                  = module.resource_group.location
  sku_name                  = "standard"
  purge_protection_enabled  = true
  soft_delete_retention_days = 30
  tags                      = local.tags
}
