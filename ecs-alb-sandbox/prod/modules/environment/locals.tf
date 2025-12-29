locals {
  retain_count = var.env == "prod" ? 5 : 2
}