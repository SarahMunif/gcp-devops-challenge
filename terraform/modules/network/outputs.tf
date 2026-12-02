
output "network_name" {
  value = module.vpc.name
}
output "nat_name" {
  value = var.nat_name
}
output "mgmt_subnet_name" {
  value      = var.mgmt_subnet_name
  depends_on = [module.vpc]
}

output "restricted_subnet_name" {
  value      = var.restricted_subnet_name
  depends_on = [module.vpc]
}
output "network_self_link" {
  value = module.vpc.self_link
}

output "mgmt_subnet_self_link" {
  value = module.vpc.subnet_self_links["${var.region}/${var.mgmt_subnet_name}"]
}

output "restricted_subnet_self_link" {
  value = module.vpc.subnet_self_links["${var.region}/${var.restricted_subnet_name}"]
}