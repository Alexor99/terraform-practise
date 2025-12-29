terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  alias  = "ap"
  region = "ap-southeast-1"
}

data "aws_availability_zones" "ap" {
  provider               = aws.ap
  state                  = "available"
  all_availability_zones = true
}