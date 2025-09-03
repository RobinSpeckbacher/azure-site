locals {
  name_prefix = "cloudproject"
  location    = "Poland Central" # theoretisch wären auch["polandcentral","uksouth","norwayeast","spaincentral","switzerlandnorth"] möglich. Polen jedoch günstig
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

# ➕ Upload-Resource
resource "null_resource" "upload_site" {
  depends_on = [module.storage]

  provisioner "local-exec" {
    command = "powershell -ExecutionPolicy Bypass -File ./upload.ps1 -account \"${module.storage.storage_account_name}\" -endpoint \"${module.storage.static_website_url}\" -sitePath ."
  }
}

output "resource_group_name" {
  value = module.rg.name
}

output "static_site_url" {
  value = module.storage.static_website_url
}
