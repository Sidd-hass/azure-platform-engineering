variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "location" {
  type        = string
  description = "Azure region for the NSGs"
}

variable "aks_subnet_id" {
  type        = string
  description = "Subnet ID for the AKS subnet"
}

variable "database_subnet_id" {
  type        = string
  description = "Subnet ID for the database subnet"
}

variable "private_endpoint_subnet_id" {
  type        = string
  description = "Subnet ID for the private endpoint subnet"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to NSGs"
  default     = {}
}
