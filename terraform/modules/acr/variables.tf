variable "acr_name" {
  description = "Azure container Registry name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group Name"
  type = string
}

variable "location" {
  description = "Azure region"
  type = string
}

variable "sku" {
  description = "ACR SKU"
  type = string
  default = "Basic"
}

variable "admin_enabled" {
  description = "Enable admin user"
  type = bool
  default = false
}

variable "tags" {
  description = "Tags applied to the ACR"
  type = map(string)
  
}