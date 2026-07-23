variable "name" {
  type        = string
  description = "AKS Cluster Name"
}

variable "location" {
  type        = string
  description = "Azure Region"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group Name"
}

variable "dns_prefix" {
  type        = string
  description = "DNS Prefix for AKS"
}

variable "default_node_pool" {
  type = object({
    name       = string
    node_count = number
    vm_size    = string
  })
  default = {
    name       = "default"
    node_count = 2
    vm_size    = "Standard_D2s_v3"
  }
  description = "Default Node Pool Configuration"
}

variable "enable_acr_pull" {
  type        = bool
  default     = false
  description = "Boolean flag to enable AcrPull role assignment"
}

variable "attach_acr_id" {
  type        = string
  default     = null
  description = "Optional ACR Resource ID for AcrPull permission"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags for AKS"
}
