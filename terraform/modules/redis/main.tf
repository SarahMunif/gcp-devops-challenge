resource "google_redis_instance" "redis" {
  project            = var.project_id
  name               = var.redis_name
  region             = var.region
  tier               = "STANDARD_HA"
  memory_size_gb     = 1
  authorized_network = var.network_self_link
}