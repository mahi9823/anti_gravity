output "id" {
  value       = azurerm_kubernetes_cluster.aks.id
  description = "AKS Resource ID"
}

output "name" {
  value       = azurerm_kubernetes_cluster.aks.name
  description = "AKS Name"
}
