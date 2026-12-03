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

module "bastion" {
  source                 = "../../modules/bastion"
  project_id             = var.project_id
  zone                   = "${var.region}-b"
  bastion_name           = var.bastion_name
  network_self_link      = module.network.network_self_link
  mgmt_subnet_self_link  = module.network.mgmt_subnet_self_link
  user_email             = var.user_email

}

module "redis" {
  source            = "../../modules/redis"
  project_id        = var.project_id
  region            = var.region
  redis_name        = var.redis_name
  network_self_link = module.network.network_self_link

}