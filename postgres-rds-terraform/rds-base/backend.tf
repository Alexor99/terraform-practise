terraform {
  backend "s3" {
    bucket = "terraform-infra-drafts-state"
    key    = "rds-base-terraform/backend"
    region = "us-east-1"
  }
}