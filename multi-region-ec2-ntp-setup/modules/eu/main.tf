terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  alias  = "eu"
  region = "eu-west-1"
}

data "aws_availability_zones" "eu" {
  provider               = aws.eu
  state                  = "available"
  all_availability_zones = true
}

