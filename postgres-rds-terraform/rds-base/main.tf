terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    postgresql = {
      source  = "jbg/postgresql"
      version = "~> 1.19"
    }
  }
}

resource "random_password" "rds_password" {
  length  = 16
  special = true
}