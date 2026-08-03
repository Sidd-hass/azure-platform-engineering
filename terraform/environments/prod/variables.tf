variable "resource_group_name" {
  type        = string
  description = "Name of the Azure resource group"
}

variable "location" {
  type        = string
  description = "Azure region for deployment"
}

variable "vnet_name" {
  type        = string
  description = "Name of the Virtual Network"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Address space for the Virtual Network"
}

variable "aks_subnet_address_prefix" {
  type        = list(string)
  description = "Address space for the AKS subnet"
}

variable "database_subnet_address_prefix" {
  type        = list(string)
  description = "Address space for the database subnet"
}

variable "private_endpoint_subnet_address_prefix" {
  type        = list(string)
  description = "Address space for the private endpoint subnet"
}

variable "aks_cluster_name" {
  type        = string
  description = "Name of the AKS cluster"
}

variable "aks_dns_prefix" {
  type        = string
  description = "DNS prefix for the AKS cluster"
}

variable "aks_kubernetes_version" {
  type        = string
  description = "Version of Kubernetes"
}

variable "aks_system_node_count" {
  type        = number
  description = "Number of system nodes in the cluster"
}

variable "aks_system_node_vm_size" {
  type        = string
  description = "VM size for system nodes"
}

variable "acr_name" {
  type        = string
  description = "Name of the Azure Container Registry (alphanumeric only)"
}

variable "key_vault_name" {
  type        = string
  description = "Name of the Azure Key Vault"
  default     = "kv-azure-platform-prod"
}

variable "environment" {
  type        = string
  description = "Deployment environment name"
  default     = "prod"
}

variable "acr_sku" {
  type        = string
  description = "Azure Container Registry SKU"
  default     = "Standard"
}

variable "acr_admin_enabled" {
  type        = bool
  description = "Enable admin account"
  default     = false
}
