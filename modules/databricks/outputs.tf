output "workspace_id" { value = azurerm_databricks_workspace.main.id }
output "workspace_url" { value = "https://${azurerm_databricks_workspace.main.workspace_url}" }
output "managed_rg" { value = azurerm_databricks_workspace.main.managed_resource_group_name }
