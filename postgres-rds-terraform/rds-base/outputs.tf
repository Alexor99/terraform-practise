output "random_password" {
  value     = random_password.rds_password.result
  sensitive = true
}

output "rds_endpoint" {
  value = module.rds.db_instance_address
}

output "rds_username" {
  value = module.rds.db_instance_username
}


output "rds_db_name" {
  value = module.rds.db_instance_name
}
