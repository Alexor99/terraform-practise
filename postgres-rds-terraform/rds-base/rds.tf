module "rds" {

  source  = "terraform-aws-modules/rds/aws"
  version = "~> 6.0"

  identifier = "test-postgres-db"

  engine         = "postgres"
  engine_version = "15.10"
  instance_class = "db.t3.micro"

  allocated_storage     = 20
  storage_type          = "gp3"
  max_allocated_storage = 30

  db_name  = local.db_name
  username = local.db_username
  password = local.db_password

  multi_az = false
  publicly_accessible    = true
  db_subnet_group_name   = local.db_subnet_group_name
  vpc_security_group_ids = local.vpc_security_group_ids

  allow_major_version_upgrade = true

  performance_insights_enabled = true
  backup_retention_period      = 7
  snapshot_identifier          = ""
  skip_final_snapshot          = true
  deletion_protection          = false
  storage_encrypted            = false
  parameters                   = []
  create_db_parameter_group    = false
  manage_master_user_password = false
}