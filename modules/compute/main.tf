# modules/compute/main.tf — Cloud Run + Service Account + IAM de mínimo privilegio

# ------------------------------------------------------------
# Service Account dedicada para Cloud Run
# ------------------------------------------------------------
resource "google_service_account" "cloud_run" {
  account_id   = "${var.name_prefix}-${var.environment}-cr-sa"
  display_name = "Service Account para Cloud Run — ${var.environment}"
  description  = "Cuenta de servicio dedicada para Cloud Run con mínimo privilegio"
}

# ------------------------------------------------------------
# IAM: permisos mínimos para la SA
# ------------------------------------------------------------
# Acceso a Cloud SQL (conexión por IP privada)
resource "google_project_iam_member" "cloud_sql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.cloud_run.email}"
}

# Logs
resource "google_project_iam_member" "log_writer" {
  project = var.project_id
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.cloud_run.email}"
}

# ------------------------------------------------------------
# Cloud Run v2 — contenedor dummy nginx
# ------------------------------------------------------------
resource "google_cloud_run_v2_service" "this" {
  name     = "${var.name_prefix}-${var.environment}-api"
  location = var.region
  description = "Servicio serverless multi-tier — contenedor nginx dummy"

  template {
    service_account = google_service_account.cloud_run.email

    # Timeout y concurrencia
    timeout  = "300s"
    max_instance_request_concurrency = var.max_concurrency

    # Escalado
    scaling {
      min_instance_count = var.min_instances
      max_instance_count = var.max_instances
    }

    # Conectar a la VPC via Serverless VPC Access Connector
    vpc_access {
      connector = var.vpc_connector_id
      egress    = "ALL_TRAFFIC"
    }

    # Contenedor
    containers {
      image = var.container_image

      resources {
        cpu_idle          = true
        startup_cpu_boost = false

        limits = {
          cpu    = var.cpu
          memory = var.memory
        }
      }

      ports {
        container_port = var.container_port
      }
    }
  }

  # Tráfico 100% a la última revisión
  traffic {
    type    = "TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST"
    percent = 100
  }

  # Dependencias
  depends_on = [
    google_project_iam_member.cloud_sql_client,
    google_project_iam_member.log_writer,
  ]
}

# ------------------------------------------------------------
# IAM: permitir invocación pública (o no) en Cloud Run
# ------------------------------------------------------------
resource "google_cloud_run_v2_service_iam_member" "public_invoker" {
  count = var.public_access ? 1 : 0

  name     = google_cloud_run_v2_service.this.name
  location = google_cloud_run_v2_service.this.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}
