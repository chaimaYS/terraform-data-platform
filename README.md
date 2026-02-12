# Terraform Data Platform

Reusable Terraform modules for provisioning cloud data platform infrastructure. Designed to be environment-agnostic and composable across projects.

## Architecture

```
environments/
├── dev/          # Development workspace
├── staging/      # Pre-production
└── prod/         # Production

modules/
├── networking/   # VNet, subnets, NSGs, private endpoints
├── storage/      # Storage accounts, containers, lifecycle policies
├── databricks/   # Workspace, clusters, instance pools, Unity Catalog
├── monitoring/   # Log Analytics, alerts, dashboards
└── security/     # Key Vault, managed identities, RBAC
```

## Usage

```hcl
module "networking" {
  source              = "./modules/networking"
  resource_group_name = var.resource_group_name
  location            = var.location
  vnet_cidr           = "10.0.0.0/16"
  environment         = var.environment
}

module "storage" {
  source              = "./modules/storage"
  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  subnet_id           = module.networking.private_subnet_id
}

module "databricks" {
  source              = "./modules/databricks"
  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  vnet_id             = module.networking.vnet_id
  private_subnet_id   = module.networking.private_subnet_id
  public_subnet_id    = module.networking.public_subnet_id
}
```

## Environments

Each environment has its own `terraform.tfvars`:

```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

## Modules

| Module | Resources | Purpose |
|--------|-----------|---------|
| networking | VNet, Subnets, NSGs, Private DNS | Network isolation and connectivity |
| storage | Storage Account, Containers, Lifecycle | Data lake storage with tiering |
| databricks | Workspace, Clusters, Unity Catalog | Analytics and ML compute |
| monitoring | Log Analytics, Alerts, Dashboards | Observability and alerting |
| security | Key Vault, Managed Identity, RBAC | Secrets and access management |

## Requirements

- Terraform >= 1.5
- Azure CLI authenticated (`az login`)
- Appropriate Azure subscription permissions

## Author

**Chaima Yedes** — Data & AI Architect
- [LinkedIn](https://www.linkedin.com/in/chaima-yedes/)
- yedeschaima5@gmail.com
