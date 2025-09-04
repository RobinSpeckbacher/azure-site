output "fqdn" { value = azurerm_traffic_manager_profile.this.fqdn }
output "url" { value = "https://${azurerm_traffic_manager_profile.this.fqdn}/" }

output "traffic_manager_fqdn" {
  description = "Die öffentliche URL des Traffic Managers"
  value       = azurerm_traffic_manager_profile.this.fqdn
}
