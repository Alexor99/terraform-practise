output "alb_dns" {
  value = aws_lb.this.dns_name
}

output "ecs_cluster_name" {
  value = aws_ecs_cluster.this.name
}

output "ecs_service_name" {
  value = aws_ecs_service.nodejs.name
}

output "ecr_repository_name" {
  value = aws_ecr_repository.nodejs_v2.name
}

output "ecs_task_family_name" {
  value = aws_ecs_task_definition.nodejs.family
}

output "domain" {
    value = var.domain
}