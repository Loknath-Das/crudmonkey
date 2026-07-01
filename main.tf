# Resource group creation
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# Module to create Vnet
module "vnet" {
  source                             = "./modules/vnet"
  resource_group_name                = azurerm_resource_group.rg.name
  location                           = azurerm_resource_group.rg.location
  vnet_name                          = var.vnet_name
  vnet_address_space                 = var.vnet_address_space
  sql_subnet_name                    = var.sql_subnet_name
  sql_subnet_address_space           = var.sql_subnet_address_space
  container_app_subnet_name          = var.container_app_subnet_name
  container_app_subnet_address_space = var.container_app_subnet_address_space
}

# Module to create the Container app environment & container app
module "containerapp" {
  source                         = "./modules/containerapp"
  resource_group_name            = azurerm_resource_group.rg.name
  location                       = azurerm_resource_group.rg.location
  container_subnet_id            = module.vnet.container_subnet_id
  container_image                = var.container_image
  log_analytics_workspace_name   = var.log_analytics_workspace_name
  container_app_environment_name = var.container_app_environment_name
  container_app_name             = var.container_app_name
  container_name                 = var.container_name
  cpu_size                       = var.cpu_size
  memory_size                    = var.memory_size
  depends_on                     = [module.vnet]
}