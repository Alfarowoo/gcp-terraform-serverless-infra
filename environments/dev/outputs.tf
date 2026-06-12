# environments/dev/outputs.tf — Salidas del entorno dev

output "project_id" {
  description = "ID del proyecto GCP"
  value       = var.project_id
}

output "region" {
  description = "Región activa del provider"
  value       = var.region
}

output "environment" {
  description = "Entorno activo"
  value       = var.environment
}

# -----------------------------------------------------------
# Networking
# -----------------------------------------------------------
output "vpc_name" {
  description = "Nombre de la VPC creada"
  value       = module.network.vpc_name
}

output "vpc_access_connector_id" {
  description = "ID del Serverless VPC Access Connector (para Cloud Run)"
  value       = module.network.vpc_access_connector_id
}

output "cloud_sql_private_ip_range" {
  description = "Rango de IPs reservado para Cloud SQL"
  value       = module.network.cloud_sql_private_ip_range
}

# -----------------------------------------------------------
# Database
# -----------------------------------------------------------
output "cloud_sql_instance_name" {
  description = "Nombre de la instancia Cloud SQL PostgreSQL"
  value       = module.database.instance_name
}

output "cloud_sql_private_ip" {
  description = "IP privada de Cloud SQL"
  value       = module.database.private_ip_address
}

output "database_name" {
  description = "Nombre de la base de datos"
  value       = module.database.database_name
}

output "db_username" {
  description = "Usuario master de la base de datos"
  value       = module.database.db_username
}

output "db_connection_string" {
  description = "String de conexión PostgreSQL (sensible)"
  value       = module.database.db_connection_string
  sensitive   = true
}

# -----------------------------------------------------------
# Compute (Cloud Run)
# -----------------------------------------------------------
output "cloud_run_service_name" {
  description = "Nombre del servicio Cloud Run"
  value       = module.compute.service_name
}

output "cloud_run_url" {
  description = "URL pública del servicio Cloud Run"
  value       = module.compute.service_url
}

output "cloud_run_sa_email" {
  description = "Service Account dedicada de Cloud Run"
  value       = module.compute.service_account_email
}

# -----------------------------------------------------------
# Security
# -----------------------------------------------------------
output "db_password_secret_name" {
  description = "Nombre del secret en Secret Manager con la password de la BD"
  value       = module.security.db_password_secret_name
}

output "app_secret_name" {
  description = "Nombre del app secret en Secret Manager"
  value       = module.security.app_secret_name
}

output "app_secret_value" {
  description = "App secret generado automáticamente (sensible)"
  value       = module.security.app_secret_value
  sensitive   = true
}
