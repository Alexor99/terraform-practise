terraform {
  backend "s3" {
    bucket = "terraform-infra-drafts-state"
    key    = "ecs-alb-sandbox/backend"
    region = "us-east-1"
  }
}