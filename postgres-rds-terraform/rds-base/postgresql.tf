# provider "postgresql" {
#   host      = module.rds.db_instance_address
#   port      = 5432
#   username  = local.db_username
#   password  = local.db_password
#   database  = local.db_name
#   sslmode   = "require"
#   superuser = false
# #   connect_timeout = 2
# }


# # PostgreSQL: app_user
# resource "postgresql_role" "app_user" {
#   name     = "app_user"
#   login    = true
#   password = aws_ssm_parameter.rds_db_password.value
#     # depends_on = [module.rds]
# }

# # PostgreSQL: db "test"
# resource "postgresql_database" "test" {
#   name = "test"
#     # depends_on = [module.rds]
# }

# # PostgreSQL: schema "test_schema" в db "test"
# resource "postgresql_schema" "test_schema" {
#   name     = "test_schema"
#   database = postgresql_database.test.name
#     # depends_on = [postgresql_database.test]
# }