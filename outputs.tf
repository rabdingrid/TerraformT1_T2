output "load_balancer_dns" {
  description = "DNS name of the load balancer"
  value       = module.network.alb_dns_name
}

output "load_balancer_url" {
  description = "URL to access the website"
  value       = "http://${module.network.alb_dns_name}"
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.network.vpc_id
}

output "auto_scaling_group_name" {
  description = "Name of the Auto Scaling Group"
  value       = module.compute.asg_name
}
