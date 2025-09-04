variable "name" { type = string }
variable "resource_group_name" { type = string }
variable "primary_host" { type = string }   # z.B. stcloudproject001.z36.web.core.windows.net
variable "secondary_host" { type = string } # z.B. stcloudproject002.zXX.web.core.windows.net
variable "primary_location" { type = string }
variable "secondary_location" { type = string }
variable "tags" {
  type    = map(string)
  default = {}
}
