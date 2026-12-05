module "reviewer-iam" {
  source        = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/project?ref=v60.0.0"
  name          = var.project_id
  project_reuse = {}

  iam_by_principals_additive = {
    "user:${var.reviewer_email}" = [
      "roles/browser",
      "roles/compute.viewer",
      "roles/redis.viewer",
      "roles/monitoring.viewer",
      "roles/logging.viewer",
      "roles/iam.securityReviewer",
    ]
  }
}
locals {
  app_sa_roles = [
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
  ]
}

resource "google_project_iam_member" "app_sa" {
  for_each = toset(local.app_sa_roles)
  project  = var.project_id
  role     = each.value
  member   = var.app_sa_iam_email
}