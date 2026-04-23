output "app_service_plan_id" {
  description = "ID of the App Service Plan"
  value       = azurerm_service_plan.app_service_plan.id
}

output "web_app_id" {
  description = "ID of the Linux Web Application"
  value       = azurerm_linux_web_app.web_app.id
}

output "web_app_hostname" {
  description = "Default hostname of the Linux Web Application"
  value       = azurerm_linux_web_app.web_app.default_hostname
}
