locals {
  office_ips = [
    "95.x.x.x/32",
    "95.x.x.x/32"
  ]
  #Find specific AZs zone_id
  az_map = zipmap(
    data.aws_availability_zones.az.names,
    data.aws_availability_zones.az.zone_ids
  )
  filtered_azs = [
    for name, id in local.az_map :
    name if id == "use1-az1" || id == "use1-az2"
  ]
  db_name                = "rdsdb"
  db_username            = "rdsdb_admin"
  db_password            = aws_ssm_parameter.rds_db_password.value
  db_subnet_group_name   = aws_db_subnet_group.rdsdb_subnet_group.name
  vpc_security_group_ids = [aws_security_group.sg.id]
}
