terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.80"
    }
    databricks = {
      source  = "databricks/databricks"
      version = "~> 1.30"
    }
  }

  backend "azurerm" {}
}

provider "azurerm" {
  features {}
}

locals {
  common_tags = merge(var.tags, {
    environment = var.environment
    project     = var.project_name
    managed_by  = "terraform"
  })
}

module "networking" {
  source              = "./modules/networking"
  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  project_name        = var.project_name
  tags                = local.common_tags
}

module "security" {
  source              = "./modules/security"
  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  project_name        = var.project_name
  tags                = local.common_tags
}

module "storage" {
  source              = "./modules/storage"
  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  project_name        = var.project_name
  subnet_id           = module.networking.private_subnet_id
  key_vault_id        = module.security.key_vault_id
  tags                = local.common_tags
}

module "databricks" {
  source              = "./modules/databricks"
  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  project_name        = var.project_name
  vnet_id             = module.networking.vnet_id
  private_subnet_id   = module.networking.private_subnet_id
  public_subnet_id    = module.networking.public_subnet_id
  storage_account_id  = module.storage.storage_account_id
  key_vault_id        = module.security.key_vault_id
  tags                = local.common_tags
}

module "monitoring" {
  source              = "./modules/monitoring"
  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  project_name        = var.project_name
  databricks_id       = module.databricks.workspace_id
  storage_account_id  = module.storage.storage_account_id
  tags                = local.common_tags
}
