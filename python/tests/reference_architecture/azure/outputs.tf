output "azure_storage_account" {
  description = "Storage account used by the Azure integration tests."
  value       = azurerm_storage_account.storageaccount.name
}

output "azure_storage_key" {
  description = "Storage account key used by the Azure integration tests."
  value       = azurerm_storage_account.storageaccount.primary_access_key
  sensitive   = true
}
