resource "aws_ssm_parameter" "rds_db_password" {

  name      = "/rds/password"
  type      = "String"
  value     = random_password.rds_password.result
  overwrite = true
}