locals {

  az_map_eu = zipmap(
    data.aws_availability_zones.eu.names,
    data.aws_availability_zones.eu.zone_ids
  )

  filtered_azs_eu = [
    for name, id in local.az_map_eu :
    name if id == "euw1-az1" || id == "euw1-az2"
  ]
}


module "vpc_eu" {
  source = "terraform-aws-modules/vpc/aws"
  version = "6.0.1"

  providers = {
    aws = aws.eu
  }
  name = "vpc-eu"
  cidr = "10.0.0.0/16"

  azs            = local.filtered_azs_eu
  public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]

  enable_dns_hostnames = true
  enable_dns_support   = true
}

output "az_map_eu" {
  value = local.az_map_eu
}

output "filtered_azs_eu" {
  value = local.filtered_azs_eu
}