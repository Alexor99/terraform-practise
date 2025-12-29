provider "postgresql" {
  host      = data.terraform_remote_state.rds.outputs.rds_endpoint
  port      = 5432
  username  = data.terraform_remote_state.rds.outputs.rds_username
  password  = data.terraform_remote_state.rds.outputs.random_password
  database  = data.terraform_remote_state.rds.outputs.rds_db_name
  sslmode   = "require"
  superuser = false
}


resource "postgresql_role" "app_user" {
  name     = "app_user"
  login    = true
  password = "test"
}

resource "postgresql_database" "test" {
  name = "test"
}

resource "postgresql_schema" "test_schema" {
  name     = "test_schema"
  database = postgresql_database.test.name
}