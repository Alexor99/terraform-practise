# Get data from rds-base
data "terraform_remote_state" "rds" {
  backend = "s3"
  config = {
    bucket = "terraform-infra-drafts-state"
    key    = "rds-base-terraform/backend"
    region = "us-east-1"
  }
}