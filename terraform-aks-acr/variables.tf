
variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
}

variable "client_id" {
  description = "Azure Service Principal Application ID"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}

variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
  default     = "Naresh-AKS-RG"
}

variable "vnet_name" {
  description = "Virtual Network name"
  type        = string
  default     = "Naresh-AKS-VNet"
}

variable "subnet_name" {
  description = "AKS subnet name"
  type        = string
  default     = "Naresh-AKS-Subnet"
}

variable "acr_name" {
  description = "Globally unique ACR name; lowercase letters and numbers only"
  type        = string
  default     = "nareshaksacr2026"
}

variable "aks_name" {
  description = "AKS cluster name"
  type        = string
  default     = "Naresh-AKS-Cluster"
}

variable "dns_prefix" {
  description = "AKS DNS prefix"
  type        = string
  default     = "nareshaksdemo"
}

variable "node_count" {
  description = "Number of AKS nodes"
  type        = number
  default     = 1
}

variable "vm_size" {
  description = "AKS node VM size"
  type        = string
  default     = "Standard_D2s_v3"
}
