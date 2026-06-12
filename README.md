# Secure Serverless Multi-Tier Infrastructure on GCP

> **Portfolio project** — Infraestructura como código (IaC) profesional que demuestra habilidades avanzadas en GCP, Terraform, seguridad y arquitectura serverless multi-capa.

Una arquitectura completa desplegada con **Terraform** que integra **Cloud Run**, **Cloud SQL (PostgreSQL)**, **VPC personalizada** y **Secret Manager**, siguiendo el principio de mínimo privilegio y buenas prácticas de seguridad en la nube.

---

## Quick path

```bash
# 1. Clonar / copiar al directorio de trabajo
cd terraform/environments/dev

# 2. Editar tu project ID
#    (abrir terraform.tfvars y completar project_id)

# 3. Crear bucket para remote state
gsutil mb gs://TU_NOMBRE_UNICO-tfstate
gsutil versioning set on gs://TU_NOMBRE_UNICO-tfstate

# 4. Descomentar backend en backend.tf y environments/dev/main.tf

# 5. Aplicar
terraform init
terraform plan
terraform apply
```

---

## Arquitectura

```mermaid
graph TB
    subgraph "Google Cloud Platform"
        subgraph "VPC Personalizada"
            CR[Cloud Run<br/>nginx:latest]
            VAC[VPC Access Connector]
            SQL[Cloud SQL<br/>PostgreSQL 16]
            PSC[Private Service Connection]
        end

        SM[Secret Manager<br/>DB Password + App Secret]
    end

    USER[Usuario / LinkedIn] --> CR
    CR --> VAC
    VAC --> SQL
    CR --> SM
    PSC --> SQL
```

### Capas

| Capa | Servicio | Propósito |
|------|----------|-----------|
| **Compute** | Cloud Run v2 | Contenedor serverless (nginx), escala a cero |
| **Database** | Cloud SQL PostgreSQL | Base de datos transaccional, solo IP privada |
| **Networking** | VPC + Connector + PSC | Red aislada, conectividad segura entre servicios |
| **Security** | Secret Manager + IAM | Secrets rotados, mínimo privilegio |

### Principios de seguridad aplicados

| Principio | Implementación |
|-----------|---------------|
| **Least Privilege** | Service Account dedicada con `cloudsql.client`, `secretmanager.secretAccessor`, `logging.logWriter` |
| **Defense in Depth** | IP privada en BD + IAM granular a nivel de secret + VPC aislada |
| **Secrets Management** | Passwords rotados automáticamente, almacenados en Secret Manager, no en código |
| **Network Isolation** | Sin IP pública en Cloud SQL, tráfico interno vía Private Service Connection |

---

## Estructura del proyecto

```
terraform/
├── backend.tf                    # Remote state GCS + providers
├── environments/dev/
│   ├── main.tf                   # Orquestación de módulos
│   ├── variables.tf              # Variables con defaults seguros
│   ├── terraform.tfvars          # Valores del entorno dev
│   └── outputs.tf                # 17 outputs (URL, IP, secrets, etc.)
└── modules/
    ├── network/                  # VPC, subred, VPC Access Connector, PSC
    ├── database/                 # Cloud SQL PostgreSQL, password rotado
    ├── compute/                  # Cloud Run, Service Account, IAM
    └── security/                 # Secret Manager, IAM granular
```

---

## Módulos en detalle

### Network

| Recurso | Descripción |
|---------|-------------|
| `google_compute_network` | VPC custom mode, routing regional |
| `google_compute_subnetwork` | Subred para VPC Access Connector (`10.8.0.0/28`) |
| `google_vpc_access_connector` | Conector serverless → VPC (min 2, max 3 instancias) |
| `google_compute_global_address` | Rango IP reservado para Private Service Connection |
| `google_service_networking_connection` | Conexión Cloud SQL ↔ VPC |
| `google_compute_firewall` | Egress restrictivo solo puerto 5432 |

### Database

| Recurso | Descripción |
|---------|-------------|
| `random_password` | Password de 24 caracteres con especiales |
| `google_sql_database_instance` | PostgreSQL 16, solo IP privada, backups diarios, PITR 7 días |
| `google_sql_database` | Base de datos `app` con UTF8 |
| `google_sql_user` | Usuario `app_admin` con password rotado |

**Variables destacadas:**
- `db_tier`: default `db-f1-micro` (tier más pequeño/económico)
- `deletion_protection`: default `false` (teardown fácil para portfolio)

### Compute

| Recurso | Descripción |
|---------|-------------|
| `google_service_account` | SA dedicada: `srvless-dev-cr-sa` |
| `google_project_iam_member` | `cloudsql.client` + `secretmanager.secretAccessor` + `logging.logWriter` |
| `google_cloud_run_v2_service` | Cloud Run con nginx, VPC connector, escala a cero |
| `google_cloud_run_v2_service_iam_member` | Acceso público (`allUsers` → `run.invoker`) |

### Security

| Recurso | Descripción |
|---------|-------------|
| `google_secret_manager_secret` | Secret DB password + App secret |
| `google_secret_manager_secret_version` | Versión inicial con el valor del secret |
| `google_secret_manager_secret_iam_member` | IAM granular a nivel de secret para la SA |

---

## Variables de entrada

| Variable | Default | Descripción |
|----------|---------|-------------|
| `project_id` | — | **Requerida.** ID del proyecto GCP |
| `region` | `us-central1` | Región de despliegue |
| `environment` | `dev` | Nombre del entorno |
| `name_prefix` | `srvless` | Prefijo para recursos |
| `connector_subnet_cidr` | `10.8.0.0/28` | CIDR del VPC Access Connector |
| `db_tier` | `db-f1-micro` | Tier de Cloud SQL |
| `db_disk_size_gb` | `20` | Tamaño del disco SSD |
| `db_backup_enabled` | `true` | Backups automáticos de Cloud SQL |
| `db_username` | `app_admin` | Usuario master de la BD |
| `database_name` | `app` | Nombre de la base de datos |
| `deletion_protection` | `false` | Protección contra eliminación |
| `container_image` | `nginx:latest` | Imagen de Cloud Run |
| `container_port` | `80` | Puerto del contenedor |
| `cpu` | `1` | CPU de Cloud Run |
| `memory` | `256Mi` | Memoria de Cloud Run |
| `min_instances` | `0` | Mínimo de instancias (escala a cero) |
| `max_instances` | `1` | Máximo de instancias |
| `public_access` | `true` | Acceso público a Cloud Run |

---

## Outputs útiles

| Output | Descripción | Sensible |
|--------|-------------|----------|
| `project_id` | ID del proyecto GCP | ❌ |
| `region` | Región activa | ❌ |
| `environment` | Entorno activo | ❌ |
| `vpc_name` | Nombre de la VPC | ❌ |
| `vpc_access_connector_id` | ID del VPC Access Connector | ❌ |
| `cloud_sql_private_ip_range` | Rango IP reservado para Cloud SQL | ❌ |
| `cloud_sql_instance_name` | Nombre de instancia Cloud SQL | ❌ |
| `cloud_sql_private_ip` | IP privada de Cloud SQL | ❌ |
| `database_name` | Nombre de la BD | ❌ |
| `db_username` | Usuario master BD | ❌ |
| `db_connection_string` | String de conexión PostgreSQL | ✅ |
| `cloud_run_service_name` | Nombre del servicio Cloud Run | ❌ |
| `cloud_run_url` | URL pública del servicio | ❌ |
| `cloud_run_sa_email` | SA de Cloud Run | ❌ |
| `db_password_secret_name` | Secret de la password de BD | ❌ |
| `app_secret_name` | Nombre del app secret | ❌ |
| `app_secret_value` | App secret generado | ✅ |

---

## Habilidades demostradas para LinkedIn

- **Infraestructura como Código (IaC)** con Terraform + módulos reutilizables
- **Seguridad en GCP**: mínimo privilegio, defense in depth, Secret Manager
- **Arquitectura serverless multi-capa** con aislamiento de red
- **Networking avanzado**: VPC, VPC Access Connector, Private Service Connection
- **Buenas prácticas**: remote state, variables con defaults, outputs sensibles, separación por entornos

---

## Próximos pasos (ideas de extensión)

- [ ] Agregar Cloud NAT para egress desde Cloud Run a internet
- [ ] Configurar Cloud Armor para WAF en Cloud Run
- [ ] Agregar un módulo de monitoring (Cloud Monitoring + alerts)
- [ ] Conectar Cloud Deploy para CI/CD
- [ ] Agregar entorno `staging` y `prod` con variables diferenciadas

---

## Disclaimer

Este proyecto **no** deploya recursos automáticamente. Revisá `terraform plan` antes de aplicar.
Algunos servicios pueden generar costos en GCP. Usá `terraform destroy` al terminar.
