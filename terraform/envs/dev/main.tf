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
  app_port               = var.app_port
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
  source                 = "../../modules/redis"
  project_id             = var.project_id
  region                 = var.region
  redis_name             = var.redis_name
  network_self_link      = module.network.network_self_link

}
module "app" {
  source                      = "../../modules/app"
  project_id                  = var.project_id
  region                    = var.region
  zone                        = var.zone
  app_name                    = var.app_name
  app_port                    = var.app_port
  network_self_link           = module.network.network_self_link
  restricted_subnet_self_link = module.network.restricted_subnet_self_link
  redis_host                  = module.redis.host
  redis_port                  = module.redis.port
  lb_name = var.lb_name
}
module "monitoring" {
  source      = "../../modules/monitoring"
  project_id  = var.project_id
  lb_ip       = module.app.lb_ip
  alert_email = var.alert_email
}
module "iam" {
  source         = "../../modules/iam"
  project_id     = var.project_id
  reviewer_email = var.reviewer_email
  app_sa_iam_email = module.app.app_sa_iam_email
}