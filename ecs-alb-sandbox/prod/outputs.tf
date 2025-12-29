output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "private_subnets" {
  value = module.vpc.private_subnets
}

output "vpc_acl_id" {
  value = module.vpc.default_network_acl_id
}

output "aws_security_group_alb_id" {
  value = aws_security_group.alb_sg.id
}

output "aws_security_group_ecs_id" {
  value = aws_security_group.ecs_sg.id
}

output "office_prefix_list_id" {
  value = aws_ec2_managed_prefix_list.office_ips.id
}

output "sandbox_prod_ns" {
  description = "NS records for sandbox.uovaws.online"
  value       = aws_route53_zone.sandbox.name_servers
}

output "gitlab_aws_access_key_id" {
  value     = aws_iam_access_key.gitlab.id
  sensitive = true
}

output "gitlab_aws_secret_access_key" {
  value     = aws_iam_access_key.gitlab.secret
  sensitive = true
}

#/modules/environment
output "dev_alb_dns" {
  value = module.dev.alb_dns
}

output "dev_ecs_service_name" {
  value = module.dev.ecs_service_name
}

# output "prod_alb_dns" {
#   value = module.prod.alb_dns
# }

# output "prod_ecs_service_name" {
#   value = module.prod.ecs_service_name
# }
