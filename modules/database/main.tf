# modules/database/main.tf — Cloud SQL PostgreSQL con IP privada y password rotado

# ------------------------------------------------------------
# Password aleatorio para el usuario de la BD
# ------------------------------------------------------------
resource "random_password" "db_master" {
  length           = 24
  special          = true
  override_special = "!$&*()-_=+[]{}<>"
  min_upper        = 2
  min_lower        = 2
  min_numeric      = 2
  min_special      = 2
}

# ------------------------------------------------------------
# Instancia Cloud SQL (PostgreSQL) — solo IP privada
# ------------------------------------------------------------
resource "google_sql_database_instance" "postgres" {
  name             = "${var.name_prefix}-${var.environment}-pg"
  database_version = "POSTGRES_16"
  region           = var.region

  settings {
    tier              = var.db_tier
    disk_type         = "PD_SSD"
    disk_size         = var.db_disk_size_gb
    disk_autoresize   = true
    activation_policy = "ALWAYS"

    # Solo IP privada — nada público
    ip_configuration {
      ipv4_enabled    = false
      private_network = var.vpc_self_link

      # Habilitar IAM DB Auth (para Cloud Run con Service Account)
      enable_private_path_for_google_cloud_services = true
    }

    backup_configuration {
      enabled                        = var.db_backup_enabled
      start_time                     = "03:00"
      point_in_time_recovery_enabled = true
      transaction_log_retention_days = 7
    }

    # Conexiones requeridas para PostgreSQL
    database_flags {
      name  = "max_connections"
      value = var.db_max_connections
    }

    connector_enforcement = "NOT_REQUIRED"
  }

  deletion_protection = var.deletion_protection
}

# ------------------------------------------------------------
# Base de datos
# ------------------------------------------------------------
resource "google_sql_database" "app" {
  name     = var.database_name
  instance = google_sql_database_instance.postgres.name
  charset  = "UTF8"
  collation = "en_US.UTF8"
}

# ------------------------------------------------------------
# Usuario master con contraseña aleatoria
# ------------------------------------------------------------
resource "google_sql_user" "master" {
  name     = var.db_username
  instance = google_sql_database_instance.postgres.name
  password = random_password.db_master.result
}
