variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "container_subnet_id" {
  type = string
}

variable "container_image" {
  type = string
}

variable "log_analytics_workspace_name" {
  type = string
}

variable "container_app_environment_name" {
  type = string
}

variable "container_app_name" {
  type = string
}

variable "container_name" {
  type = string
}

variable "cpu_size" {
  type    = number
  default = 0.25
}

variable "memory_size" {
  type    = string
  default = "0.5Gi"
}
