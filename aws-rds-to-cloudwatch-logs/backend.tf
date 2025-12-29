terraform {
  backend "s3" {
    bucket = "terraform-infra-drafts-state"
    key    = "aws-rds-to-cloudwatch-logs/backend"
    region = "us-east-1"
  }
}