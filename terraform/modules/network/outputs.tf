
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