variable "project_id" {
  type = string
}

variable "reviewer_email" {
  description = "Email of the reviewer who gets read-only access to the environment."
  type        = string
}
variable "app_sa_iam_email" {
  description = "App VM service account in IAM format (serviceAccount:...)."
  type        = string
}