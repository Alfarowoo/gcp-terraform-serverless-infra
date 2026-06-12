# modules/network/variables.tf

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

variable "connector_subnet_cidr" {
  description = "Rango CIDR para la subred del Serverless VPC Access Connector (ej. 10.8.0.0/28)"
  type        = string
  default     = "10.8.0.0/28"
}
