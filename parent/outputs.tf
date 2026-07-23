output "resource_groups" {
  value       = { for k, v in module.resource_group : k => v.name }
  description = "Resource Group Names"
}

output "acr_login_servers" {
  value       = { for k, v in module.acr : k => v.login_server }
  description = "ACR Login Servers"
}

output "aks_clusters" {
  value       = { for k, v in module.aks : k => v.name }
  description = "AKS Cluster Names"
}
