resource "azurerm_databricks_workspace" "main" {
  name                        = "${var.project_name}-${var.environment}-dbw"
  resource_group_name         = var.resource_group_name
  location                    = var.location
  sku                         = var.environment == "prod" ? "premium" : "standard"
  managed_resource_group_name = "${var.project_name}-${var.environment}-dbw-managed"

  custom_parameters {
    virtual_network_id                                   = var.vnet_id
    private_subnet_name                                  = element(split("/", var.private_subnet_id), length(split("/", var.private_subnet_id)) - 1)
    public_subnet_name                                   = element(split("/", var.public_subnet_id), length(split("/", var.public_subnet_id)) - 1)
    no_public_ip                                         = var.environment == "prod"
    storage_account_name                                 = "${replace(var.project_name, "-", "")}${var.environment}dbfs"
    private_subnet_network_security_group_association_id  = var.private_subnet_id
    public_subnet_network_security_group_association_id   = var.public_subnet_id
  }

  tags = var.tags
}

resource "databricks_cluster" "shared" {
  cluster_name            = "${var.environment}-shared"
  spark_version           = var.spark_version
  node_type_id            = var.node_type
  autotermination_minutes = var.environment == "prod" ? 30 : 15
  data_security_mode      = "USER_ISOLATION"

  autoscale {
    min_workers = var.environment == "prod" ? 2 : 1
    max_workers = var.environment == "prod" ? 8 : 4
  }

  spark_conf = {
    "spark.databricks.delta.optimizeWrite.enabled" = "true"
    "spark.databricks.delta.autoCompact.enabled"   = "true"
  }

  depends_on = [azurerm_databricks_workspace.main]
}

resource "databricks_sql_endpoint" "warehouse" {
  name             = "${var.environment}-warehouse"
  cluster_size     = var.environment == "prod" ? "Medium" : "Small"
  max_num_clusters = var.environment == "prod" ? 4 : 1
  auto_stop_mins   = 15

  channel {
    name = "CHANNEL_NAME_CURRENT"
  }

  depends_on = [azurerm_databricks_workspace.main]
}
# UC metastore
