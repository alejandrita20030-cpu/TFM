# --- Action Group (email) ---
resource "azurerm_monitor_action_group" "main" {
  name                = "ag-${local.prefix}"
  resource_group_name = azurerm_resource_group.main.name
  short_name          = "tfgalert"
  tags                = local.tags

  email_receiver {
    name                    = "admin"
    email_address           = var.alert_email
    use_common_alert_schema = true
  }
}

# --- Alerta: CPU > 80% (sobre el App Service Plan, no el Web App) ---
resource "azurerm_monitor_metric_alert" "cpu" {
  name                = "alert-cpu-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  scopes              = [azurerm_service_plan.main.id]
  description         = "CPU del App Service Plan supera el 80%"
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  tags                = local.tags

  criteria {
    metric_namespace = "Microsoft.Web/serverfarms"
    metric_name      = "CpuPercentage"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}

# --- Alerta: HTTP 5xx errors ---
resource "azurerm_monitor_metric_alert" "http5xx" {
  name                = "alert-http5xx-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  scopes              = [azurerm_linux_web_app.main.id]
  description         = "Errores HTTP 5xx en el App Service"
  severity            = 1
  frequency           = "PT5M"
  window_size         = "PT15M"
  tags                = local.tags

  criteria {
    metric_namespace = "Microsoft.Web/sites"
    metric_name      = "Http5xx"
    aggregation      = "Total"
    operator         = "GreaterThan"
    threshold        = 5
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}

# --- Alerta: Response Time > 3s ---
resource "azurerm_monitor_metric_alert" "response_time" {
  name                = "alert-rtime-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  scopes              = [azurerm_linux_web_app.main.id]
  description         = "Tiempo de respuesta supera 3 segundos"
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  tags                = local.tags

  criteria {
    metric_namespace = "Microsoft.Web/sites"
    metric_name      = "HttpResponseTime"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 3
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}

# --- Alerta: MySQL conexiones > 40 ---
resource "azurerm_monitor_metric_alert" "mysql_connections" {
  name                = "alert-mysqlconn-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  scopes              = [azurerm_mysql_flexible_server.main.id]
  description         = "Conexiones MySQL superan el límite"
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  tags                = local.tags

  criteria {
    metric_namespace = "Microsoft.DBforMySQL/flexibleServers"
    metric_name      = "active_connections"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 40
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}
