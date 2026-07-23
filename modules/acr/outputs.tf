output "id" {
  value       = azurerm_container_registry.acr.id
  description = "ACR Resource ID"
}

output "name" {
  value       = azurerm_container_registry.acr.name
  description = "ACR Name"
}

output "login_server" {
  value       = azurerm_container_registry.acr.login_server
  description = "ACR Login Server"
}
