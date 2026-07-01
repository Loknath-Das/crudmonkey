output "app_url" {
  value = "https://${azurerm_container_app.demo.ingress[0].fqdn}"
}
