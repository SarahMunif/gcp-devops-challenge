output "instance_group" {
  value = module.app-mig.group_manager.instance_group
}
output "lb_ip" {
  value = module.alb.address[""]
}
output "app_sa_iam_email" {
  value = module.app-template.service_account_iam_email
}