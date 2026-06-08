output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "app_service_name" {
  value = azurerm_linux_web_app.main.name
}

output "app_url" {
  value = "https://${azurerm_linux_web_app.main.default_hostname}"
}

output "mysql_server_fqdn" {
  value     = azurerm_mysql_flexible_server.main.fqdn
  sensitive = true
}

output "mysql_db_name" {
  value = azurerm_mysql_flexible_database.main.name
}

output "key_vault_name" {
  value = azurerm_key_vault.main.name
}

output "application_insights_key" {
  value     = azurerm_application_insights.main.instrumentation_key
  sensitive = true
}
