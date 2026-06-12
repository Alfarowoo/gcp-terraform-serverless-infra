# modules/security/main.tf — Secret Manager, secrets, e IAM granular

# ------------------------------------------------------------
# 1. Secret: DB Password (de Cloud SQL)
# ------------------------------------------------------------
resource "google_secret_manager_secret" "db_password" {
  secret_id = "${var.name_prefix}-${var.environment}-db-password"
  replication {
    auto {}
  }

  labels = {
    environment = var.environment
    managed-by  = "terraform"
  }
}

resource "google_secret_manager_secret_version" "db_password" {
  secret      = google_secret_manager_secret.db_password.id
  secret_data = var.db_password
}

# ------------------------------------------------------------
# 2. Secret: App Secret (ej. JWT, API key — demo)
# ------------------------------------------------------------
resource "random_password" "app_secret" {
  length  = 32
  special = false
}

resource "google_secret_manager_secret" "app_secret" {
  secret_id = "${var.name_prefix}-${var.environment}-app-secret"
  replication {
    auto {}
  }

  labels = {
    environment = var.environment
    managed-by  = "terraform"
  }
}

resource "google_secret_manager_secret_version" "app_secret" {
  secret      = google_secret_manager_secret.app_secret.id
  secret_data = random_password.app_secret.result
}

# ------------------------------------------------------------
# 3. IAM: Acceso granular a nivel de secret (defense in depth)
# Solo el SA de Cloud Run puede leer el DB password
# ------------------------------------------------------------
resource "google_secret_manager_secret_iam_member" "db_password_accessor" {
  count     = var.cloud_run_sa_email != "" ? 1 : 0
  secret_id = google_secret_manager_secret.db_password.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${var.cloud_run_sa_email}"
}

resource "google_secret_manager_secret_iam_member" "app_secret_accessor" {
  count     = var.cloud_run_sa_email != "" ? 1 : 0
  secret_id = google_secret_manager_secret.app_secret.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${var.cloud_run_sa_email}"
}
