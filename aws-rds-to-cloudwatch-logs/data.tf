data "aws_availability_zones" "az" {
  provider               = aws
  state                  = "available"
  all_availability_zones = true
}

