module "bastion" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/compute-vm?ref=v60.0.0"
  project_id = var.project_id
  zone       = var.zone
  name       = var.bastion_name
  tags       = ["bastion"]

  network_interfaces = [{
    network    = var.network_self_link
    subnetwork = var.mgmt_subnet_self_link   
  }]

  metadata = {
    enable-oslogin = "TRUE"
  }

  service_account = {
    auto_create = true
  }
  iap_tunnel_iam = {
  "roles/iap.tunnelResourceAccessor" = [
    "user:${var.user_email}"
  ]
  }

}


