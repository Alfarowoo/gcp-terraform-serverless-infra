# modules/database/variables.tf

variable "name_prefix" {
  description = "Prefijo para nombrar recursos"
  type        = string
}

variable "environment" {
  description = "Nombre del entorno"
  type        = string
}

variable "region" {
  description = "Región de GCP"
  type        = string
}

variable "vpc_self_link" {
  description = "Self-link de la VPC (para conectar Cloud SQL via Private Service Connection)"
  type        = string
}

variable "db_tier" {
  description = "Tier de la instancia Cloud SQL (ej. db-f1-micro, db-custom-1-3840)"
  type        = string
  default     = "db-f1-micro"
}

variable "db_disk_size_gb" {
  description = "Tamaño del disco en GB"
  type        = number
  default     = 20
}

variable "db_backup_enabled" {
  description = "Habilitar backups automáticos"
  type        = bool
  default     = true
}

variable "db_max_connections" {
  description = "Máximo de conexiones simultáneas a PostgreSQL"
  type        = number
  default     = 25
}

variable "db_username" {
  description = "Nombre del usuario master de la base de datos"
  type        = string
  default     = "app_admin"
}

variable "database_name" {
  description = "Nombre de la base de datos a crear"
  type        = string
  default     = "app"
}

variable "deletion_protection" {
  description = "Proteger la instancia contra eliminación accidental"
  type        = bool
  default     = false
}
