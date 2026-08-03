variable "key_vault_name" {
  type        = string
  description = "Name of the Azure Key Vault"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the Resource Group"
}

variable "location" {
  type        = string
  description = "Azure Region for Key Vault"
}

variable "sku_name" {
  type        = string
  description = "SKU Name for Key Vault (standard or premium)"
  default     = "standard"
}

variable "enabled_for_disk_encryption" {
  type        = bool
  description = "Enable disk encryption for Key Vault"
  default     = true
}

variable "soft_delete_retention_days" {
  type        = number
  description = "Soft delete retention days"
  default     = 7
}

variable "purge_protection_enabled" {
  type        = bool
  description = "Enable purge protection"
  default     = false
}

variable "enable_rbac_authorization" {
  type        = bool
  description = "Enable RBAC Authorization for Key Vault"
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to Key Vault"
  default     = {}
}
