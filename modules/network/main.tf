# modules/network/main.tf — VPC personalizada, subredes, Serverless VPC Access Connector
# y Private Service Connection para Cloud SQL con IP privada.

# ------------------------------------------------------------
# VPC
# ------------------------------------------------------------
resource "google_compute_network" "this" {
  name                    = "${var.name_prefix}-${var.environment}-vpc"
  description             = "VPC personalizada para serverless multi-tier"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"

  # Necesario para Private Service Connection
  delete_default_routes_on_create = false
}

# ------------------------------------------------------------
# Subred principal (para VPC Access Connector)
# ------------------------------------------------------------
resource "google_compute_subnetwork" "connector" {
  name          = "${var.name_prefix}-${var.environment}-connector-subnet"
  description   = "Subred para Serverless VPC Access Connector"
  ip_cidr_range = var.connector_subnet_cidr
  region        = var.region
  network       = google_compute_network.this.id

  private_ip_google_access = true
}

# ------------------------------------------------------------
# Rango de IPs privadas para Cloud SQL (Private Service Connection)
# ------------------------------------------------------------
resource "google_compute_global_address" "cloud_sql_psc" {
  name          = "${var.name_prefix}-${var.environment}-cloudsql-psa"
  description   = "Rango de IPs privadas reservado para Cloud SQL"
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = 16
  network       = google_compute_network.this.id
}

# ------------------------------------------------------------
# Private Service Connection (Cloud SQL → VPC)
# ------------------------------------------------------------
resource "google_service_networking_connection" "cloud_sql" {
  network                 = google_compute_network.this.id
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.cloud_sql_psc.name]

  depends_on = [
    google_compute_network.this,
    google_compute_global_address.cloud_sql_psc,
  ]
}

# ------------------------------------------------------------
# Serverless VPC Access Connector (Cloud Run → VPC)
# ------------------------------------------------------------
resource "google_vpc_access_connector" "this" {
  name          = "${var.name_prefix}-${var.environment}-vpc-connector"
  region        = var.region
  network       = google_compute_network.this.name
  subnet {
    name = google_compute_subnetwork.connector.name
  }

  # machine_type = "e2-micro"  # default es e2-micro
  min_instances = 2
  max_instances = 3

  depends_on = [
    google_compute_network.this,
    google_compute_subnetwork.connector,
  ]
}

# ------------------------------------------------------------
# Firewall — Egress hacia Cloud SQL (puerto PostgreSQL)
# ------------------------------------------------------------
resource "google_compute_firewall" "allow_to_cloud_sql" {
  name          = "${var.name_prefix}-${var.environment}-allow-to-cloudsql"
  description   = "Permite tráfico desde el connector hacia Cloud SQL (tcp:5432)"
  network       = google_compute_network.this.name
  direction     = "EGRESS"
  priority      = 1000

  allow {
    protocol = "tcp"
    ports    = ["5432"]
  }

  destination_ranges = ["${google_compute_global_address.cloud_sql_psc.address}/${google_compute_global_address.cloud_sql_psc.prefix_length}"]
}
