# Log analytics workspace for container app 
resource "azurerm_log_analytics_workspace" "main" {
  name                = var.log_analytics_workspace_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

# VNet-integrated Container Apps Environment
resource "azurerm_container_app_environment" "main" {
  name                           = var.container_app_environment_name
  location                       = var.location
  resource_group_name            = var.resource_group_name
  log_analytics_workspace_id     = azurerm_log_analytics_workspace.main.id
  infrastructure_subnet_id       = var.container_subnet_id
  internal_load_balancer_enabled = false

  lifecycle {
    ignore_changes = [infrastructure_subnet_id, infrastructure_resource_group_name]
  }
}

resource "azurerm_container_app" "demo" {
  name                         = var.container_app_name
  container_app_environment_id = azurerm_container_app_environment.main.id
  resource_group_name          = var.resource_group_name
  revision_mode                = "Single"

  template {
    container {
      name   = var.container_name
      image  = var.container_image
      cpu    = var.cpu_size
      memory = var.memory_size
    }
  }

  ingress {
    external_enabled = true
    target_port      = 8080
    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }
}
