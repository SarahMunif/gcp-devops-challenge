output "instance_group" {
  value = module.app-mig.group_manager.instance_group
}
output "lb_ip" {
  value = module.alb.address[""]
}