
output "static_website_url" {
  value = azurerm_storage_account.this.primary_web_endpoint
}

output "static_website_host" {
  value = azurerm_storage_account.this.primary_web_host
}


output "storage_account_name" {
  value = azurerm_storage_account.this.name
}

output "primary_access_key" {
  value     = azurerm_storage_account.this.primary_access_key
  sensitive = true
}

output "location" {
  value = var.location
}
