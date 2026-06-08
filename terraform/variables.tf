variable "environment" {
  description = "Entorno de despliegue"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Región de Azure"
  type        = string
  default     = "spaincentral"
}

variable "availability_zone" {
  description = "Zona de disponibilidad dentro de la región (Spain Central: 1, 2 o 3)"
  type        = string
  default     = "1"
}

variable "project" {
  description = "Nombre del proyecto (prefijo de recursos)"
  type        = string
  default     = "tfgweb"
}

variable "mysql_admin_user" {
  description = "Usuario administrador de MySQL"
  type        = string
  default     = "adminuser"
}

variable "mysql_admin_password" {
  description = "Contraseña administrador de MySQL"
  type        = string
  sensitive   = true
}

variable "alert_email" {
  description = "Email para recibir alertas"
  type        = string
}

variable "mysql_db_name" {
  description = "Nombre de la base de datos"
  type        = string
  default     = "tasksdb"
}
