resource "aws_acm_certificate" "wildcard" {
  domain_name       = "*.sandbox.uovaws.online"
  validation_method = "DNS"
}
