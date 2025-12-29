terraform {
  backend "s3" {
    bucket = "terraform-infra-drafts-state"
    key    = "tf-moved-block/backend"
    region = "us-east-1"
  }
}