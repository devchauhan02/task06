variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "sql_server_name" {
  description = "Name of the SQL Server"
  type        = string
}

variable "sql_database_name" {
  description = "Name of the SQL Database"
  type        = string
}

variable "sql_admin_username" {
  description = "SQL Server administrator username"
  type        = string
}

variable "sql_database_sku" {
  description = "SQL Database SKU/service model"
  type        = string
  default     = "S2"
}

variable "key_vault_id" {
  description = "ID of the existing Key Vault to store secrets"
  type        = string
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

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
