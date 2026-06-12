# modules/network/outputs.tf

output "vpc_id" {
  description = "ID de la VPC"
  value       = google_compute_network.this.id
}

output "vpc_name" {
  description = "Nombre de la VPC"
  value       = google_compute_network.this.name
}

output "connector_subnet_name" {
  description = "Nombre de la subred del conector"
  value       = google_compute_subnetwork.connector.name
}

output "vpc_access_connector_id" {
  description = "ID del Serverless VPC Access Connector"
  value       = google_vpc_access_connector.this.id
}

output "cloud_sql_private_ip_range" {
  description = "Rango de IPs reservado para Cloud SQL (Private Service Connection)"
  value       = google_compute_global_address.cloud_sql_psc.address
}

output "service_networking_connection" {
  description = "Nombre del servicio de Private Service Connection"
  value       = google_service_networking_connection.cloud_sql.id
}
