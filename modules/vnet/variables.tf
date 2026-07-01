variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "vnet_address_space" {
  type = list(string)
}

variable "sql_subnet_name" {
  type = string
}

variable "sql_subnet_address_space" {
  type = list(string)
}

variable "container_app_subnet_name" {
  type = string
}

variable "container_app_subnet_address_space" {
  type = list(string)
}
