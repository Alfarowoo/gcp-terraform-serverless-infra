# modules/database/outputs.tf

output "instance_name" {
  description = "Nombre de la instancia Cloud SQL"
  value       = google_sql_database_instance.postgres.name
}

output "instance_self_link" {
  description = "Self-link de la instancia Cloud SQL"
  value       = google_sql_database_instance.postgres.self_link
}

output "private_ip_address" {
  description = "IP privada de la instancia Cloud SQL"
  value       = google_sql_database_instance.postgres.private_ip_address
}

output "database_name" {
  description = "Nombre de la base de datos creada"
  value       = google_sql_database.app.name
}

output "db_username" {
  description = "Usuario master de la base de datos"
  value       = google_sql_user.master.name
}

output "db_password" {
  description = "Contraseña del usuario master (sensible — almacenar en Secret Manager)"
  value       = random_password.db_master.result
  sensitive   = true
}

output "db_connection_string" {
  description = "String de conexión para PostgreSQL (host: IP privada)"
  value       = "postgresql://${google_sql_user.master.name}:${random_password.db_master.result}@${google_sql_database_instance.postgres.private_ip_address}:5432/${google_sql_database.app.name}"
  sensitive   = true
}
