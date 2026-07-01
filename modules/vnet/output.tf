output "vnet_id" {
  value = azurerm_virtual_network.main.id
}

output "private_subnet_id" {
  value = azurerm_subnet.sql.id
}

output "container_subnet_id" {
  value = azurerm_subnet.container.id
}
