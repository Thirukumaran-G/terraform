output "load_balancer_ip" {
  description = "Open this in browser — your React app"
  value       = module.load_balancer.lb_ip
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "mig_name" {
  value = module.mig.mig_name
}

output "instance_group" {
  value = module.mig.instance_group
}