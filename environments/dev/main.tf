# environments/dev/main.tf — Provider + módulos del entorno dev

terraform {
  required_version = ">= 1.5"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  backend "gcs" {
    # bucket = "mi-proyecto-tfstate"
    # prefix = "terraform/serverless-infra/dev"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

provider "random" {
  # sin configuración adicional
}

# -----------------------------------------------------------
# Módulos
# -----------------------------------------------------------
module "network" {
  source = "../../modules/network"

  name_prefix          = var.name_prefix
  environment          = var.environment
  region               = var.region
  connector_subnet_cidr = var.connector_subnet_cidr
}

module "database" {
  source = "../../modules/database"

  name_prefix       = var.name_prefix
  environment       = var.environment
  region            = var.region
  vpc_self_link     = module.network.vpc_id
  db_tier           = var.db_tier
  db_disk_size_gb   = var.db_disk_size_gb
  db_backup_enabled = var.db_backup_enabled
  db_username       = var.db_username
  database_name     = var.database_name
  deletion_protection = var.deletion_protection

  depends_on = [module.network]
}

module "compute" {
  source = "../../modules/compute"

  name_prefix      = var.name_prefix
  environment      = var.environment
  region           = var.region
  project_id       = var.project_id
  vpc_connector_id = module.network.vpc_access_connector_id
  container_image  = var.container_image
  container_port   = var.container_port
  cpu              = var.cpu
  memory           = var.memory
  min_instances    = var.min_instances
  max_instances    = var.max_instances
  public_access    = var.public_access

  depends_on = [module.network]
}

module "security" {
  source = "../../modules/security"

  name_prefix       = var.name_prefix
  environment       = var.environment
  db_password       = module.database.db_password
  cloud_run_sa_email = module.compute.service_account_email

  depends_on = [
    module.database,
    module.compute,
  ]
}
