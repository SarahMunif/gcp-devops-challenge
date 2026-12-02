module "network" {
  source                 = "../../modules/network"
  project_id             = var.project_id
  region                 = var.region
  network_name           = var.network_name
  mgmt_subnet_name       = var.mgmt_subnet_name
  restricted_subnet_name = var.restricted_subnet_name
  mgmt_subnet_cidr       = var.mgmt_subnet_cidr
  restricted_subnet_cidr = var.restricted_subnet_cidr
  nat_name               = var.nat_name 
}