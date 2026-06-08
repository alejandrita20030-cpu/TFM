data "azurerm_client_config" "current" {}

# --- App Service Plan (B1 - mínimo coste) ---
resource "azurerm_service_plan" "main" {
  name                = "asp-${local.prefix}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  os_type             = "Linux"
  sku_name            = "B1"
  tags                = local.tags
}

# --- App Service (PHP 8.2) ---
resource "azurerm_linux_web_app" "main" {
  name                = "app-${local.prefix}-${local.suffix}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  service_plan_id     = azurerm_service_plan.main.id
  https_only          = true
  tags                = local.tags

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.app.id]
  }

  # Indicar que las Key Vault references usen la User Assigned Identity
  key_vault_reference_identity_id = azurerm_user_assigned_identity.app.id

  site_config {
    application_stack {
      php_version = "8.2"
    }
    always_on = false # B1 no requiere always_on
  }

  app_settings = {
    "DB_HOST"     = azurerm_mysql_flexible_server.main.fqdn
    "DB_NAME"     = var.mysql_db_name
    "DB_USER"     = var.mysql_admin_user
    "DB_PASSWORD" = "@Microsoft.KeyVault(SecretUri=${azurerm_key_vault_secret.mysql_password.id})"
    "APPINSIGHTS_INSTRUMENTATIONKEY"        = azurerm_application_insights.main.instrumentation_key
    "APPLICATIONINSIGHTS_CONNECTION_STRING" = azurerm_application_insights.main.connection_string
  }

  logs {
    http_logs {
      file_system {
        retention_in_days = 7
        retention_in_mb   = 35
      }
    }
    application_logs {
      file_system_level = "Information"
    }
  }
}

# --- Key Vault access para App Service ---
resource "azurerm_key_vault_access_policy" "app" {
  key_vault_id = azurerm_key_vault.main.id
  tenant_id    = data.azurerm_client_config.current.tenant_id
  object_id    = azurerm_user_assigned_identity.app.principal_id

  secret_permissions = ["Get", "List"]
}
