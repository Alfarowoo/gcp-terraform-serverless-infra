# Terraform Docs — Secure Serverless Multi-Tier Infrastructure

> Generado en formato terraform-docs. Documentación completa de requirements, providers, módulos, recursos, inputs y outputs.

---

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |
| <a name="requirement_google"></a> [google](#requirement\_google) | ~> 6.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | ~> 3.6 |

---

## Providers

| Name | Version |
|------|---------|
| <a name="provider_google"></a> [google](#provider\_google) | ~> 6.0 |
| <a name="provider_random"></a> [random](#provider\_random) | ~> 3.6 |

---

## Modules

| Name | Source | Description |
|------|--------|-------------|
| <a name="module_network"></a> [network](#module\_network) | `../../modules/network` | VPC, subnets, VPC Access Connector, PSC |
| <a name="module_database"></a> [database](#module\_database) | `../../modules/database` | Cloud SQL PostgreSQL, solo IP privada |
| <a name="module_compute"></a> [compute](#module\_compute) | `../../modules/compute` | Cloud Run, Service Account, IAM |
| <a name="module_security"></a> [security](#module\_security) | `../../modules/security` | Secret Manager, IAM granular |

---

## Resources

### [network](./modules/network/)

| Name | Type |
|------|------|
| `google_compute_network.this` | resource |
| `google_compute_subnetwork.connector` | resource |
| `google_compute_global_address.cloud_sql_psc` | resource |
| `google_service_networking_connection.cloud_sql` | resource |
| `google_vpc_access_connector.this` | resource |
| `google_compute_firewall.allow_to_cloud_sql` | resource |

### [database](./modules/database/)

| Name | Type |
|------|------|
| `random_password.db_master` | resource |
| `google_sql_database_instance.postgres` | resource |
| `google_sql_database.app` | resource |
| `google_sql_user.master` | resource |

### [compute](./modules/compute/)

| Name | Type |
|------|------|
| `google_service_account.cloud_run` | resource |
| `google_project_iam_member.cloud_sql_client` | resource |
| `google_project_iam_member.secret_accessor` | resource |
| `google_project_iam_member.log_writer` | resource |
| `google_cloud_run_v2_service.this` | resource |
| `google_cloud_run_v2_service_iam_member.public_invoker` | resource |

### [security](./modules/security/)

| Name | Type |
|------|------|
| `random_password.app_secret` | resource |
| `google_secret_manager_secret.db_password` | resource |
| `google_secret_manager_secret_version.db_password` | resource |
| `google_secret_manager_secret.app_secret` | resource |
| `google_secret_manager_secret_version.app_secret` | resource |
| `google_secret_manager_secret_iam_member.db_password_accessor` | resource |
| `google_secret_manager_secret_iam_member.app_secret_accessor` | resource |

---

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_project_id"></a> [project\_id](#input\_project\_id) | ID del proyecto en GCP | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | Región de GCP | `string` | `"us-central1"` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Nombre del entorno | `string` | `"dev"` | no |
| <a name="input_name_prefix"></a> [name\_prefix](#input\_name\_prefix) | Prefijo para recursos | `string` | `"srvless"` | no |
| <a name="input_connector_subnet_cidr"></a> [connector\_subnet\_cidr](#input\_connector\_subnet\_cidr) | CIDR del VPC Access Connector | `string` | `"10.8.0.0/28"` | no |
| <a name="input_db_tier"></a> [db\_tier](#input\_db\_tier) | Tier de Cloud SQL | `string` | `"db-f1-micro"` | no |
| <a name="input_db_disk_size_gb"></a> [db\_disk\_size\_gb](#input\_db\_disk\_size\_gb) | Tamaño del disco SSD | `number` | `20` | no |
| <a name="input_db_backup_enabled"></a> [db\_backup\_enabled](#input\_db\_backup\_enabled) | Backups automáticos | `bool` | `true` | no |
| <a name="input_db_username"></a> [db\_username](#input\_db\_username) | Usuario master BD | `string` | `"app_admin"` | no |
| <a name="input_database_name"></a> [database\_name](#input\_database\_name) | Nombre de la BD | `string` | `"app"` | no |
| <a name="input_deletion_protection"></a> [deletion\_protection](#input\_deletion\_protection) | Protección contra eliminación | `bool` | `false` | no |
| <a name="input_container_image"></a> [container\_image](#input\_container\_image) | Imagen de Cloud Run | `string` | `"nginx:latest"` | no |
| <a name="input_container_port"></a> [container\_port](#input\_container\_port) | Puerto del contenedor | `number` | `80` | no |
| <a name="input_cpu"></a> [cpu](#input\_cpu) | CPU de Cloud Run | `string` | `"1"` | no |
| <a name="input_memory"></a> [memory](#input\_memory) | Memoria de Cloud Run | `string` | `"256Mi"` | no |
| <a name="input_min_instances"></a> [min\_instances](#input\_min\_instances) | Mínimo de instancias | `number` | `0` | no |
| <a name="input_max_instances"></a> [max\_instances](#input\_max\_instances) | Máximo de instancias | `number` | `1` | no |
| <a name="input_public_access"></a> [public\_access](#input\_public\_access) | Acceso público a Cloud Run | `bool` | `true` | no |

---

## Outputs

| Name | Description | Sensitive |
|------|-------------|:---------:|
| <a name="output_project_id"></a> [project\_id](#output\_project\_id) | ID del proyecto GCP | no |
| <a name="output_region"></a> [region](#output\_region) | Región activa | no |
| <a name="output_environment"></a> [environment](#output\_environment) | Entorno activo | no |
| <a name="output_vpc_name"></a> [vpc\_name](#output\_vpc\_name) | Nombre de la VPC | no |
| <a name="output_vpc_access_connector_id"></a> [vpc\_access\_connector\_id](#output\_vpc\_access\_connector\_id) | ID del VPC Access Connector | no |
| <a name="output_cloud_sql_private_ip_range"></a> [cloud\_sql\_private\_ip\_range](#output\_cloud\_sql\_private\_ip\_range) | Rango IP reservado Cloud SQL | no |
| <a name="output_cloud_sql_instance_name"></a> [cloud\_sql\_instance\_name](#output\_cloud\_sql\_instance\_name) | Nombre de instancia Cloud SQL | no |
| <a name="output_cloud_sql_private_ip"></a> [cloud\_sql\_private\_ip](#output\_cloud\_sql\_private\_ip) | IP privada Cloud SQL | no |
| <a name="output_database_name"></a> [database\_name](#output\_database\_name) | Nombre de la BD | no |
| <a name="output_db_username"></a> [db\_username](#output\_db\_username) | Usuario master BD | no |
| <a name="output_db_connection_string"></a> [db\_connection\_string](#output\_db\_connection\_string) | String de conexión PostgreSQL | yes |
| <a name="output_cloud_run_service_name"></a> [cloud\_run\_service\_name](#output\_cloud\_run\_service\_name) | Nombre del servicio Cloud Run | no |
| <a name="output_cloud_run_url"></a> [cloud\_run\_url](#output\_cloud\_run\_url) | URL pública de Cloud Run | no |
| <a name="output_cloud_run_sa_email"></a> [cloud\_run\_sa\_email](#output\_cloud\_run\_sa\_email) | SA de Cloud Run | no |
| <a name="output_db_password_secret_name"></a> [db\_password\_secret\_name](#output\_db\_password\_secret\_name) | Secret de password de BD | no |
| <a name="output_app_secret_name"></a> [app\_secret\_name](#output\_app\_secret\_name) | App secret name | no |
| <a name="output_app_secret_value"></a> [app\_secret\_value](#output\_app\_secret\_value) | App secret value | yes |
