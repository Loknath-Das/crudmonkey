variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "invigrid-rg"
}

# VNet Variables
variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
}

variable "sql_subnet_name" {
  description = "Name of the subnet for the SQL private endpoint"
  type        = string
}

variable "sql_subnet_address_space" {
  description = "Address prefix for the SQL subnet"
  type        = list(string)
}

variable "container_app_subnet_name" {
  description = "Name of the subnet for Container Apps"
  type        = string
}

variable "container_app_subnet_address_space" {
  description = "Address prefix for the Container Apps subnet"
  type        = list(string)
}

# Container App Variables
variable "container_image" {
  description = "Docker image for the demo container app"
  type        = string
}

variable "log_analytics_workspace_name" {
  description = "Name of the Log Analytics workspace"
  type        = string
}

variable "container_app_environment_name" {
  description = "Name of the Container Apps environment"
  type        = string
}

variable "container_app_name" {
  description = "Name of the Container App"
  type        = string
}

variable "container_name" {
  description = "Name of the container inside the Container App"
  type        = string
}

variable "cpu_size" {
  description = "CPU allocation for the container (in cores)"
  type        = number
  default     = 0.25
}

variable "memory_size" {
  description = "Memory allocation for the container"
  type        = string
  default     = "0.5Gi"
}
