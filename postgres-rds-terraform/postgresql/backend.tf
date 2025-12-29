terraform {
  backend "s3" {
    bucket = "terraform-infra-drafts-state"
    key    = "postgresql-terraform/backend"
    region = "us-east-1"
  }
}