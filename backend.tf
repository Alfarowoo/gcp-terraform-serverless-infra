# backend.tf — Remote State en GCS
# NOTA: Antes de aplicar, creá el bucket manualmente o con gsutil:
#   gsutil mb gs://<NOMBRE_UNICO>-tfstate
#   gsutil versioning set on gs://<NOMBRE_UNICO>-tfstate

terraform {
  backend "gcs" {
    # bucket = "mi-proyecto-tfstate"
    # prefix = "terraform/serverless-infra/dev"
  }

  required_version = ">= 1.0"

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
}
