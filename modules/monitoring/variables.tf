variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "environment" { type = string }
variable "project_name" { type = string }
variable "databricks_id" { type = string }
variable "storage_account_id" { type = string }
variable "alert_email" { type = string; default = "platform@example.com" }
variable "tags" { type = map(string); default = {} }
