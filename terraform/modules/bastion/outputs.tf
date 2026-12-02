output "bastion_name" {
  value = var.bastion_name
}

output "bastion_internal_ip" {
  value = module.bastion.internal_ip
}
