variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "environment" { type = string }
variable "project_name" { type = string }
variable "vnet_id" { type = string }
variable "private_subnet_id" { type = string }
variable "public_subnet_id" { type = string }
variable "storage_account_id" { type = string }
variable "key_vault_id" { type = string }
variable "spark_version" { type = string; default = "14.3.x-scala2.12" }
variable "node_type" { type = string; default = "Standard_DS3_v2" }
variable "tags" { type = map(string); default = {} }
