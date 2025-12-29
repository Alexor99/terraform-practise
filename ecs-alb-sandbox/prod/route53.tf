resource "aws_route53_zone" "sandbox" {
  name = "sandbox.uovaws.online"
  comment  = "Sandbox hosted zone for ECS Fargate"
  provider = aws.prod

}
