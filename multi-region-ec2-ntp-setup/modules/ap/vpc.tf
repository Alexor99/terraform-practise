locals {
  az_map_ap = zipmap(
    data.aws_availability_zones.ap.names,
    data.aws_availability_zones.ap.zone_ids
  )

  filtered_azs_ap = [
    for name, id in local.az_map_ap :
    name if id == "apse1-az1" || id == "apse1-az2"
  ]
}


module "vpc_ap" {
  source = "terraform-aws-modules/vpc/aws"
  version = "6.0.1"

  providers = {
    aws = aws.ap
  }

  name = "vpc-ap"
  cidr = "10.1.0.0/16"

  azs            = local.filtered_azs_ap
  public_subnets = ["10.1.1.0/24", "10.1.2.0/24"]

  enable_dns_hostnames = true
  enable_dns_support   = true
}

output "az_map_ap" {
  value = local.az_map_ap
}

output "filtered_azs_ap" {
  value = local.filtered_azs_ap
}