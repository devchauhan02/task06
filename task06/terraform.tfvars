name_prefix              = "cmaz-49e4rswo-mod6"
location                 = "West US"
existing_key_vault_name  = "cmaz-49e4rswo-mod6-kv"
existing_key_vault_rg    = "cmaz-49e4rswo-mod6-kv-rg"
sql_admin_username       = "sqladmin"
sql_database_sku         = "S2"
sql_admin_secret_name    = "sql-admin-name"
sql_password_secret_name = "sql-admin-password"
allowed_ip_address       = "18.153.146.156"
firewall_rule_name       = "allow-verification-ip"
app_service_plan_sku     = "P0v3"
dotnet_version           = "8.0"

tags = {
  Creator = "devashish_chauhan@epam.com"
}
