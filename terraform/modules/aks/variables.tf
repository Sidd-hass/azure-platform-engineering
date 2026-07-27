variable "cluster_name" {
  type        = string
  description = "Name of the AKS cluster"
}

variable "location" {
  type        = string
  description = "Azure region for the AKS cluster"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "dns_prefix" {
  type        = string
  description = "DNS prefix for the AKS cluster"
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version"
}

variable "system_node_count" {
  type        = number
  description = "Number of system nodes in default node pool"
  default     = 1
}

variable "system_node_vm_size" {
  type        = string
  description = "VM size for system nodes"
  default     = "Standard_B2s"
}

variable "vnet_subnet_id" {
  type        = string
  description = "Subnet ID where AKS worker nodes will be attached"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to AKS cluster"
  default     = {}
}
