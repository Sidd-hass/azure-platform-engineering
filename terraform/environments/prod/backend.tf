terraform {
  backend "azurerm" {
    resource_group_name  = "rg-azure-platform-tfstate"
    storage_account_name = "stsidjl4y2ews"
    container_name       = "tfstate"
    key                  = "prod/terraform.tfstate"
  }
}
