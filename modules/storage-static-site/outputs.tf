
output "static_website_url" {
  value = azurerm_storage_account.this.primary_web_endpoint
}

output "static_website_host" {
  value = azurerm_storage_account.this.primary_web_host
}

# Storage Account Name (für CLI Uploads nützlich)
output "storage_account_name" {
  value = azurerm_storage_account.this.name
}
