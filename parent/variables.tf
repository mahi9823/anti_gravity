variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string))
  }))
  description = "Map of Resource Groups to create"
}

variable "acrs" {
  type = map(object({
    name               = string
    resource_group_key = string
    sku                = optional(string)
    admin_enabled      = optional(bool)
    tags               = optional(map(string))
  }))
  description = "Map of Container Registries to create"
}

variable "aks_clusters" {
  type = map(object({
    name               = string
    resource_group_key = string
    dns_prefix         = string
    acr_key            = optional(string)
    default_node_pool  = object({
      name       = string
      node_count = number
      vm_size    = string
    })
    tags               = optional(map(string))
  }))
  description = "Map of AKS clusters to create"
}
