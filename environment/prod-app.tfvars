location            = "Central India"
resource_group_name = "crudmonkey-rg"

# VNet Configuration
vnet_name                          = "crudmonkey-vnet"
vnet_address_space                 = ["10.0.0.0/16"]
sql_subnet_name                    = "sql-subnet"
sql_subnet_address_space           = ["10.0.1.0/24"]
container_app_subnet_name          = "container-subnet"
container_app_subnet_address_space = ["10.0.2.0/23"]

# Container App Configuration
container_image                = "godmaycry/crudmonkey-site:latest"
log_analytics_workspace_name   = "crudmonkey-logs"
container_app_environment_name = "crudmonkey-cae"
container_app_name             = "crudmonkey-site"
container_name                 = "crudmonkey-site"
cpu_size                       = 0.25
memory_size                    = "0.5Gi"
