module "vpc" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/net-vpc?ref=v60.0.0"
  project_id = var.project_id
  name       = var.network_name

  subnets = [
    {
      name          = var.mgmt_subnet_name
      region        = var.region
      ip_cidr_range = var.mgmt_subnet_cidr
    },
    {
      name          = var.restricted_subnet_name
      region        = var.region
      ip_cidr_range = var.restricted_subnet_cidr
    },
  ]
}

module "firewall" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/net-vpc-firewall?ref=v60.0.0"
  project_id = var.project_id
  network    = module.vpc.name

  default_rules_config = {
    disabled = true
  }

  ingress_rules = {
    allow-iap-ssh-to-bastion = {
        description   = "Allow SSH to the bastion only from the IAP TCP forwarding range."
        source_ranges = ["35.235.240.0/20"]
        targets       = ["bastion"]
        rules         = [{ protocol = "tcp", ports = ["22"] }]
    }
    allow-bastion-ssh-to-app = {
        description = "Allow SSH to app VMs only from the bastion."
        sources     = ["bastion"]
        targets     = ["app"]
        rules       = [{ protocol = "tcp", ports = ["22"] }]
    }
    allow-health-checks-to-app = {
        description   = "Allow Google health check ranges to reach the app port."
        source_ranges = ["35.191.0.0/16", "130.211.0.0/22"]
        targets       = ["app"]
        rules         = [{ protocol = "tcp", ports = [var.app_port] }]
}
  }
}

module "nat" {
  source         = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/net-cloudnat?ref=v60.0.0"
  project_id     = var.project_id
  region         = var.region
  name           = var.nat_name
  router_network = module.vpc.self_link
}