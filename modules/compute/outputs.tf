# modules/compute/outputs.tf

output "service_name" {
  description = "Nombre del servicio Cloud Run"
  value       = google_cloud_run_v2_service.this.name
}

output "service_url" {
  description = "URL del servicio Cloud Run"
  value       = google_cloud_run_v2_service.this.uri
}

output "service_account_email" {
  description = "Email de la Service Account dedicada"
  value       = google_service_account.cloud_run.email
}

output "service_account_id" {
  description = "ID de la Service Account dedicada"
  value       = google_service_account.cloud_run.id
}

output "location" {
  description = "Región donde está desplegado Cloud Run"
  value       = google_cloud_run_v2_service.this.location
}

output "latest_ready_revision" {
  description = "Última revisión lista del servicio"
  value       = google_cloud_run_v2_service.this.latest_ready_revision
}
