
variable "project_id" {
  description = "GCP project ID."
  type        = string
}

variable "app_port" {
  description = "app port"
  type        = string
}

variable "zone" {
  type = string
}
variable "region" {
  type = string
}

variable "app_name" {
  type = string
}
variable "network_self_link" {
  description = "Self link of the VPC."
  type        = string
}

variable "restricted_subnet_self_link" {
  description = "Self link of the restricted subnet."
  type        = string
}

variable "redis_host" {
  description = "Memorystore Redis host IP."
  type        = string
}

variable "redis_port" {
  description = "Memorystore Redis port."
  type        = number
}
variable "lb_name" {
  type = string
}