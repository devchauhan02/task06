data "azurerm_key_vault" "existing" {
  name                = var.existing_key_vault_name
  resource_group_name = var.existing_key_vault_rg
}


resource "azurerm_resource_group" "main" {
  name     = local.rg_name
  location = var.location

  tags = var.tags
}


module "sql" {
  source = "./modules/sql"

  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  sql_server_name          = local.sql_server_name
  sql_database_name        = local.sql_db_name
  sql_admin_username       = local.sql_admin_username
  sql_database_sku         = var.sql_database_sku
  key_vault_id             = data.azurerm_key_vault.existing.id
  sql_admin_secret_name    = var.sql_admin_secret_name
  sql_password_secret_name = var.sql_password_secret_name
  allowed_ip_address       = var.allowed_ip_address
  firewall_rule_name       = var.firewall_rule_name

  tags = var.tags
}

# WebApp Module
module "webapp" {
  source = "./modules/webapp"

  resource_group_name   = azurerm_resource_group.main.name
  location              = azurerm_resource_group.main.location
  app_service_plan_name = local.asp_name
  app_service_plan_sku  = var.app_service_plan_sku
  web_app_name          = local.app_name
  dotnet_version        = var.dotnet_version
  sql_connection_string = module.sql.sql_connection_string

  tags = var.tags
}
