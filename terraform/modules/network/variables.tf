variable "vnet_name" {
  type        = string
  description = "Name of the Virtual Network"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "location" {
  type        = string
  description = "Azure region for the VNet"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Address space for the Virtual Network"
}

variable "aks_subnet_address_prefix" {
  type        = list(string)
  description = "Address prefix for the AKS subnet"
}

variable "database_subnet_address_prefix" {
  type        = list(string)
  description = "Address prefix for the database subnet"
}

variable "private_endpoint_subnet_address_prefix" {
  type        = list(string)
  description = "Address prefix for the private endpoint subnet"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to networking resources"
  default     = {}
}
