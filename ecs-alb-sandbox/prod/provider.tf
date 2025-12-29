terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.14.0"
    }
  }
}

provider "aws" {
  alias   = "prod"
  region  = "us-east-1"
  # profile = "arrise-sandbox"

  default_tags {
    tags = {
      repo        = "infra-drafts"
      project     = "ecs-alb-sandbox"
      costcenter  = "my-costcenter"
      environment = "production"
    }
  }
}

