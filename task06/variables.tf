variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
  default     = "cmaz-49e4rswo-mod6"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "West US"
}

variable "existing_key_vault_name" {
  description = "Name of the existing Key Vault"
  type        = string
}

variable "existing_key_vault_rg" {
  description = "Resource group name of the existing Key Vault"
  type        = string
}

variable "sql_admin_username" {
  description = "SQL Server administrator username"
  type        = string
  default     = "sqladmin"
}

variable "sql_database_sku" {
  description = "SQL Database SKU/service model"
  type        = string
  default     = "S2"
}

variable "sql_admin_secret_name" {
  description = "Name of the Key Vault secret for SQL admin username"
  type        = string
  default     = "sql-admin-name"
}

variable "sql_password_secret_name" {
  description = "Name of the Key Vault secret for SQL admin password"
  type        = string
  default     = "sql-admin-password"
}

variable "allowed_ip_address" {
  description = "IP address allowed to connect to SQL Server"
  type        = string
}

variable "firewall_rule_name" {
  description = "Name of the firewall rule for verification IP"
  type        = string
  default     = "allow-verification-ip"
}

variable "app_service_plan_sku" {
  description = "SKU for the App Service Plan"
  type        = string
  default     = "P0v3"
}

variable "dotnet_version" {
  description = ".NET version for the Web Application"
  type        = string
  default     = "8.0"
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
