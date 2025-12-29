locals {

  az_map = zipmap(
    data.aws_availability_zones.az.names,
    data.aws_availability_zones.az.zone_ids
  )

  filtered_azs = [
    for name, id in local.az_map :
    name if id == "use1-az1" || id == "use1-az2"
  ]
}


module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.0.1"

  providers = {
    aws = aws
  }
  name = "vpc"
  cidr = "10.0.0.0/16"

  azs            = local.filtered_azs
  public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]

  enable_dns_hostnames = true
  enable_dns_support   = true
}

resource "aws_db_subnet_group" "rdsdb_subnet_group" {
  name       = "rdsdb-sub-grp"
  subnet_ids = module.vpc.public_subnets
  tags = {
    Name = "RDS DB Subnet Group"
  }
}

# output "az_map" {
#   value = local.az_map
# }

