# modules/security/outputs.tf

output "db_password_secret_id" {
  description = "ID del secret que contiene la contraseña de la BD"
  value       = google_secret_manager_secret.db_password.id
}

output "db_password_secret_name" {
  description = "Nombre del secret de la BD (para referencia en la app)"
  value       = google_secret_manager_secret.db_password.secret_id
}

output "app_secret_name" {
  description = "Nombre del app secret (para referencia en la app)"
  value       = google_secret_manager_secret.app_secret.secret_id
}

output "app_secret_value" {
  description = "Valor del app secret generado (sensible)"
  value       = random_password.app_secret.result
  sensitive   = true
}
