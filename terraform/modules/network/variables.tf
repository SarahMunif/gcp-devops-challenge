variable "project_id" {
  description = "GCP project ID."
  type        = string
}

variable "region" {
  description = "Region for subnets and Cloud NAT."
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
  description = "Name of the custom mgmt subnet."  
  type = string
}

variable "restricted_subnet_name" {
  description = "Name of the custom restricted subnet."  
  type = string
}
variable "mgmt_subnet_cidr" {
  description = "CIDR of the management subnet (bastion)."
  type        = string
}

variable "restricted_subnet_cidr" {
  description = "CIDR of the restricted subnet (private workloads)."
  type        = string
}

variable "app_port" {
  description = "app port."
  type        = string
}
