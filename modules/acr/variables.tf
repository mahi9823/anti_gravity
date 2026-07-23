variable "name" {
  type        = string
  description = "ACR Name (Globally unique, alphanumeric)"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group Name"
}

variable "location" {
  type        = string
  description = "Azure Region"
}

variable "sku" {
  type        = string
  default     = "Standard"
  description = "ACR SKU (Basic, Standard, Premium)"
}

variable "admin_enabled" {
  type        = bool
  default     = false
  description = "Enable admin user on ACR"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags for ACR"
}
