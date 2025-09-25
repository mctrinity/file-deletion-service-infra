output "resource_group_name" {
  description = "Resource group name"
  value       = data.azurerm_resource_group.rg.name
}

output "tfstate_storage_account_name" {
  description = "Terraform state storage account name"
  value       = data.azurerm_storage_account.tfstate.name
}

output "app_storage_account_name" {
  description = "App storage account name"
  value       = azurerm_storage_account.app.name
}

output "app_storage_account_primary_connection_string" {
  description = "Primary connection string for the app storage account"
  value       = azurerm_storage_account.app.primary_connection_string
  sensitive   = true
}

output "app_storage_container_name" {
  description = "Blob container name for app file testing"
  value       = azurerm_storage_container.appfiles.name
}
