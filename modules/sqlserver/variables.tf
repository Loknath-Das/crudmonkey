variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "sql_admin_username" {
  type      = string
  sensitive = true
}

variable "sql_admin_password" {
  type      = string
  sensitive = true
}

variable "private_subnet_id" {
  type = string
}

variable "vnet_id" {
  type = string
}

variable "public_network_access_enabled" {
  type    = bool
  default = false
}

variable "sql_database" {
  type = string
}

variable "private_endpoint_name" {
  type = string
}
