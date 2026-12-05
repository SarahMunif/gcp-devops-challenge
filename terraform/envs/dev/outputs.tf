output "lb_ip" {
  description = "Static public IP of the external HTTP load balancer."
  value       = module.app.lb_ip
}

output "redis_host" {
  description = "Private IP of the Memorystore Redis instance."
  value       = module.redis.host
}
