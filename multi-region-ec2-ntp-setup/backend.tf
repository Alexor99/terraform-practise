terraform {
  backend "s3" {
    bucket = "terraform-infra-drafts-state"
    key    = "multi-region-ec2-ntp-setup/backend"
    region = "us-east-1"
  }
}