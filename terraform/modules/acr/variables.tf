variable "acr_name" {
  description = "Azure Container Registry name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group Name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "sku" {
  description = "ACR SKU"
  type        = string
  default     = "Basic"
}

variable "admin_enabled" {
  description = "Enable admin user"
  type        = bool
  default     = false
}

variable "attach_to_aks_principal_id" {
  description = "Optional Principal ID of the AKS cluster identity for AcrPull role assignment"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags applied to the ACR"
  type        = map(string)
  default     = {}
}