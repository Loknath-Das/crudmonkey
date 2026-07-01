# Resource block to add azure virtual network
resource "azurerm_virtual_network" "main" {
  name                = var.vnet_name
  address_space       = var.vnet_address_space
  location            = var.location
  resource_group_name = var.resource_group_name
}

# Resource block to add Subnet for SQL Server
resource "azurerm_subnet" "sql" {
  name                 = var.sql_subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = var.sql_subnet_address_space

  private_endpoint_network_policies = "Disabled"
}

# Resource block to add Subnet for Container Apps
resource "azurerm_subnet" "container" {
  name                 = var.container_app_subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = var.container_app_subnet_address_space

  delegation {
    name = "containerapp-delegation"
    service_delegation {
      name    = "Microsoft.App/environments"
      actions = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
    }
  }
}
