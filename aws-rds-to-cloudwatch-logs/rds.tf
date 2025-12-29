module "db_shards_masters" {

  source  = "terraform-aws-modules/rds/aws"
  version = "= 5.9.0"

  identifier = "rdsdb-logs-to-cw"

  engine                     = "postgres"
  engine_version             = "15.10"
  auto_minor_version_upgrade = false
  instance_class             = "db.t3.micro"

  allocated_storage     = 20
  storage_type          = "gp3"
  max_allocated_storage = 30

  username               = "rdsdb"
  password               = random_password.rds_password.result
  create_random_password = false

  multi_az = false
  #   iops                   = 100
  apply_immediately      = false
  create_db_subnet_group = false
  publicly_accessible    = true
  db_subnet_group_name   = aws_db_subnet_group.rdsdb_subnet_group.name
  vpc_security_group_ids = [aws_security_group.sg.id]

  maintenance_window = "Sun:00:00-Sun:03:00"
  backup_window      = "03:00-04:00"

  allow_major_version_upgrade = true

  performance_insights_enabled = true
  backup_retention_period      = 7
  snapshot_identifier          = ""
  skip_final_snapshot          = true
  deletion_protection          = false
  storage_encrypted            = false
  parameters                   = []
  create_db_parameter_group    = false
  parameter_group_name         = aws_db_parameter_group.postgres_logs.name

  enabled_cloudwatch_logs_exports        = ["postgresql", "upgrade"]
  create_cloudwatch_log_group            = true
  cloudwatch_log_group_retention_in_days = 90
}

resource "aws_db_parameter_group" "postgres_logs" {
  name   = "db-shards-masters-logging"
  family = "postgres15"

  parameter {
    name  = "log_statement"
    value = "ddl"
  }

  parameter {
    name  = "log_min_duration_statement"
    value = "500"
  }

  parameter {
    name  = "log_connections"
    value = "1"
  }

  parameter {
    name  = "log_disconnections"
    value = "1"
  }

  parameter {
    name  = "log_hostname"
    value = "1"
  }

  parameter {
    name  = "log_min_error_statement"
    value = "error"
  }
}

resource "random_password" "rds_password" {
  length  = 16
  special = true
}