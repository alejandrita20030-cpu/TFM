resource "random_string" "suffix" {
  length  = 4
  special = false
  upper   = false
}

locals {
  prefix = "${var.project}-${var.environment}"
  suffix = random_string.suffix.result
  tags = {
    environment = var.environment
    managedby   = "terraform"
    project     = var.project
  }
}

# --- Resource Group ---
resource "azurerm_resource_group" "main" {
  name     = "rg-${local.prefix}"
  location = var.location
  tags     = local.tags
}

# --- Managed Identity ---
resource "azurerm_user_assigned_identity" "app" {
  name                = "id-${local.prefix}-${local.suffix}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  tags                = local.tags
}
