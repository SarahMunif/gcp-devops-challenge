variable "project_id" {
  description = "GCP project ID."
  type        = string
}

variable "region" {
  description = "Default region."
  type        = string
}

variable "zone" {
  description = "Default zone."
  type        = string
}

variable "network_name" {
  description = "Name of the custom VPC."
  type        = string
}

variable "nat_name" {
  description = "Name of the Cloud NAT."
  type        = string
}

variable "mgmt_subnet_name" {
  description = "Name of the management subnet."
  type        = string
}

variable "restricted_subnet_name" {
  description = "Name of the restricted subnet."
  type        = string
}

variable "mgmt_subnet_cidr" {
  description = "CIDR of the management subnet."
  type        = string
}

variable "restricted_subnet_cidr" {
  description = "CIDR of the restricted subnet."
  type        = string
}

variable "bastion_name" {
  description = "Name of the bastion VM."
  type        = string
}

variable "user_email" {
  description = "Email of the user allowed to SSH into the bastion via IAP."
  type        = string
}

variable "redis_name" {
  description = "Name of the Memorystore Redis instance."
  type        = string
}

variable "app_name" {
  description = "Name of the app instance template."
  type        = string
}

variable "app_port" {
  description = "Port the application listens on."
  type        = number
}

variable "lb_name" {
  description = "load balancer ip"
  type        = string
}
variable "alert_email" {
  description = "alert email"
  type        = string
}
variable "reviewer_email" {
  description = "reviewer email iam"
  type        = string
}
