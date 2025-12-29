output "rds_password" {
  value     = random_password.rds_password.result
  sensitive = true
}

output "db_host" {
  value       = module.db_shards_masters.db_instance_endpoint
  description = "RDS endpoint (host) for connecting"
}

output "filtered_azs" {
  value = local.filtered_azs
}