resource "azurerm_traffic_manager_profile" "this" {
  name                   = var.name # z. B. "cloudproject-tm001"
  resource_group_name    = var.resource_group_name
  traffic_routing_method = "Performance"

  dns_config {
    relative_name = var.name # z. B. "cloudproject-tm001"
    ttl           = 30
  }

  # Health-Probe für die Endpoints
  monitor_config {
    protocol                     = "HTTPS"
    port                         = 443
    path                         = "/"
    interval_in_seconds          = 30
    timeout_in_seconds           = 10
    tolerated_number_of_failures = 3
  }

  tags = var.tags
}

# Externe Endpoints: die beiden Static Website Hosts (ohne https://)
resource "azurerm_traffic_manager_external_endpoint" "primary" {
  name              = "storage-pl"
  profile_id        = azurerm_traffic_manager_profile.this.id
  target            = var.primary_host
  endpoint_location = var.primary_location # z. B. "Poland Central"
  priority          = 1
  enabled           = true
}

resource "azurerm_traffic_manager_external_endpoint" "secondary" {
  name              = "storage-es"
  profile_id        = azurerm_traffic_manager_profile.this.id
  target            = var.secondary_host
  endpoint_location = var.secondary_location # z. B. "Spain Central"
  priority          = 2
  enabled           = true
}
