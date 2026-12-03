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
  description = "Name of the nat."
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
  description = "Name of bastion vm"
  type        = string
}

variable "user_email" {
  description = "Email of the user allowed to SSH into the bastion via IAP."
  type        = string
}
variable "redis_name" {
  type = string
}
