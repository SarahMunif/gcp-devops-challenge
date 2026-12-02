variable "project_id" {
  type = string
}

variable "zone" {
  type = string
}

variable "bastion_name" {
  type = string
}

variable "network_self_link" {
  description = "Self link of the VPC."
  type        = string
}

variable "mgmt_subnet_self_link" {
  description = "Self link of the management subnet."
  type        = string
}
variable "user_email" {
  description = "Email of the user allowed to SSH into the bastion via IAP."
  type        = string
}