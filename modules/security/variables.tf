# modules/security/variables.tf

variable "name_prefix" {
  description = "Prefijo para nombrar recursos"
  type        = string
}

variable "environment" {
  description = "Nombre del entorno"
  type        = string
}

variable "db_password" {
  description = "Contraseña de la base de datos a almacenar en Secret Manager"
  type        = string
  sensitive   = true
}

variable "cloud_run_sa_email" {
  description = "Email de la Service Account de Cloud Run (para IAM granular en secrets)"
  type        = string
  default     = ""
}
