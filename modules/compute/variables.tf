# modules/compute/variables.tf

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

variable "project_id" {
  description = "ID del proyecto GCP (necesario para IAM project-level)"
  type        = string
}

variable "vpc_connector_id" {
  description = "ID del Serverless VPC Access Connector"
  type        = string
}

variable "container_image" {
  description = "Imagen del contenedor a desplegar en Cloud Run"
  type        = string
  default     = "nginx:latest"
}

variable "container_port" {
  description = "Puerto del contenedor"
  type        = number
  default     = 80
}

variable "cpu" {
  description = "CPU asignada al contenedor (ej. 1, 2)"
  type        = string
  default     = "1"
}

variable "memory" {
  description = "Memoria asignada al contenedor (ej. 256Mi, 512Mi, 1Gi)"
  type        = string
  default     = "256Mi"
}

variable "min_instances" {
  description = "Mínimo de instancias (0 = escala a cero para ahorrar costos)"
  type        = number
  default     = 0
}

variable "max_instances" {
  description = "Máximo de instancias"
  type        = number
  default     = 1
}

variable "max_concurrency" {
  description = "Máximo de solicitudes simultáneas por instancia"
  type        = number
  default     = 80
}

variable "public_access" {
  description = "Permitir invocación pública (allUsers) a Cloud Run"
  type        = bool
  default     = true
}
