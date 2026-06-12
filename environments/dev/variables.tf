# environments/dev/variables.tf — Variables base del proyecto

variable "project_id" {
  description = "ID del proyecto en GCP donde se desplegará la infraestructura"
  type        = string
}

variable "region" {
  description = "Región de GCP para desplegar los recursos (ej. us-central1, southamerica-east1)"
  type        = string
  default     = "us-central1"
}

variable "environment" {
  description = "Nombre del entorno (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "name_prefix" {
  description = "Prefijo para nombrar recursos y evitar colisiones"
  type        = string
  default     = "srvless"
}

variable "connector_subnet_cidr" {
  description = "Rango CIDR para la subred del Serverless VPC Access Connector"
  type        = string
  default     = "10.8.0.0/28"
}

# -----------------------------------------------------------
# Database
# -----------------------------------------------------------
variable "db_tier" {
  description = "Tier de Cloud SQL (db-f1-micro, db-custom-1-3840, etc.)"
  type        = string
  default     = "db-f1-micro"
}

variable "db_disk_size_gb" {
  description = "Tamaño del disco en GB para Cloud SQL"
  type        = number
  default     = 20
}

variable "db_backup_enabled" {
  description = "Habilitar backups automáticos de Cloud SQL"
  type        = bool
  default     = true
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
  description = "Protección contra eliminación de recursos (default false para portfolio/teardown fácil)"
  type        = bool
  default     = false
}

# -----------------------------------------------------------
# Compute (Cloud Run)
# -----------------------------------------------------------
variable "container_image" {
  description = "Imagen del contenedor para Cloud Run"
  type        = string
  default     = "nginx:latest"
}

variable "container_port" {
  description = "Puerto del contenedor"
  type        = number
  default     = 80
}

variable "cpu" {
  description = "CPU para Cloud Run (ej. 1, 2)"
  type        = string
  default     = "1"
}

variable "memory" {
  description = "Memoria para Cloud Run (ej. 256Mi, 512Mi, 1Gi)"
  type        = string
  default     = "256Mi"
}

variable "min_instances" {
  description = "Mínimo de instancias (0 = escala a cero)"
  type        = number
  default     = 0
}

variable "max_instances" {
  description = "Máximo de instancias"
  type        = number
  default     = 1
}

variable "public_access" {
  description = "Habilitar acceso público a Cloud Run (allUsers)"
  type        = bool
  default     = true
}
