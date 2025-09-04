locals {
  name_prefix = "cloudproject"
  location    = "Poland Central" # alternativ: ["polandcentral","uksouth","norwayeast","spaincentral","switzerlandnorth"] möglich. Polen jedoch günstig
  tags = {
    Project     = "site"
    Environment = "dev"
    Owner       = "robin"
    ManagedBy   = "terraform"
  }
}

module "rg" {
  source      = "../../modules/resource-group"
  name_prefix = local.name_prefix
  location    = local.location
  tags        = local.tags
}

module "storage" {
  source               = "../../modules/storage-static-site"
  storage_account_name = "stcloudproject001"
  resource_group_name  = module.rg.name
  location             = module.rg.location
  replication_type     = "LRS"
  index_document       = "index.html"
  error_document       = "404.html"
  tags                 = local.tags
}

module "storage2" {
  source               = "../../modules/storage-static-site"
  storage_account_name = "stcloudproject002"
  resource_group_name  = module.rg.name
  location             = "Spain Central"
  replication_type     = "LRS"
  index_document       = "index.html"
  error_document       = "404.html"
  tags                 = merge(local.tags, { Region = "spain" })
}

module "tm" {
  source              = "../../modules/traffic-manager"
  name                = "cloudproject-tm001"
  resource_group_name = module.rg.name

  primary_host       = module.storage.static_website_host
  secondary_host     = module.storage2.static_website_host
  primary_location   = module.storage.location  # "Poland Central"
  secondary_location = module.storage2.location # "Spain Central"

  tags = local.tags
}

resource "null_resource" "upload_site" {
  depends_on = [module.storage]

  triggers = {
    index_hash = filesha1("${path.module}/index.html")
    error_hash = filesha1("${path.module}/404.html")
  }

  provisioner "local-exec" {
    command = "powershell -ExecutionPolicy Bypass -File ./upload.ps1 -account \"${module.storage.storage_account_name}\" -endpoint \"${module.storage.static_website_url}\" -key \"${module.storage.primary_access_key}\" -sitePath ."
  }
}


resource "null_resource" "upload_site2" {
  depends_on = [module.storage2]

  triggers = {
    index_hash = filesha1("${path.module}/index.html")
    error_hash = filesha1("${path.module}/404.html")
  }

  provisioner "local-exec" {
    command = "powershell -ExecutionPolicy Bypass -File ./upload.ps1 -account \"${module.storage2.storage_account_name}\" -endpoint \"${module.storage2.static_website_url}\" -key \"${module.storage2.primary_access_key}\" -sitePath ."
  }
}


output "resource_group_name" {
  value = module.rg.name
}

output "static_site_url" {
  value = module.storage.static_website_url
}


output "traffic_manager_url" {
  value = module.tm.traffic_manager_fqdn
}
