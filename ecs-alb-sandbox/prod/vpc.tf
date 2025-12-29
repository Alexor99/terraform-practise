module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.0.1"

  providers = {
    aws = aws.prod
  }
  name = "vpc"
  cidr = "10.0.0.0/16"

  azs             = local.filtered_azs
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.11.0/24", "10.0.12.0/24"]

  enable_dns_hostnames = true
  enable_dns_support   = true

  enable_nat_gateway = true
  single_nat_gateway = true
}