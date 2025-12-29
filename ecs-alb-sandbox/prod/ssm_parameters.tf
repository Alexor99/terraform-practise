resource "aws_ssm_parameter" "healthcheck_url" {
  for_each = local.envs

  name        = "/envs/${each.key}/nodejs_healthcheck_url"
  type        = "String"
  value       = "https://${each.value.domain}/health"
  overwrite   = true
}

resource "aws_ssm_parameter" "ecs_cluster" {
  for_each = local.envs

  name        = "/envs/${each.key}/ecs_cluster"
  type        = "String"
  value       = each.value.ecs_cluster_name
  overwrite   = true
}

resource "aws_ssm_parameter" "ecs_service" {
  for_each = local.envs

  name        = "/envs/${each.key}/ecs_service"
  type        = "String"
  value       = each.value.ecs_service_name
  overwrite   = true
}

resource "aws_ssm_parameter" "ecr_repository" {
  for_each = local.envs

  name        = "/envs/${each.key}/ecr_repository"
  type        = "String"
  value       = each.value.ecr_repository_name
  overwrite   = true
}

resource "aws_ssm_parameter" "ecs_task_family" {
  for_each = local.envs

  name        = "/envs/${each.key}/ecs_task_family"
  type        = "String"
  value       = each.value.ecs_task_family_name
  overwrite   = true
}