output "vnet_id" {
  value = module.networking.vnet_id
}

output "storage_account_name" {
  value = module.storage.storage_account_name
}

output "databricks_workspace_url" {
  value = module.databricks.workspace_url
}

output "key_vault_uri" {
  value = module.security.key_vault_uri
}

output "log_analytics_workspace_id" {
  value = module.monitoring.workspace_id
}
