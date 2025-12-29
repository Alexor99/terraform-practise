
resource "aws_instance" "web_eu" {
  # count                  = 3
  ami                         = var.ami_id_eu
  instance_type               = "t2.small"
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.sg_web_eu.id]
  availability_zone           = module.vpc_eu.azs[0]
  user_data                   = var.user_data
  subnet_id                   = module.vpc_eu.public_subnets[0]
  associate_public_ip_address = true
  user_data_replace_on_change = true
  iam_instance_profile        = aws_iam_instance_profile.ssm_instance_profile.name
  depends_on                  = [aws_iam_instance_profile.ssm_instance_profile]

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "web_eu"
  }
}


data "aws_availability_zones" "available" {
  state = "available"
}

output "available_azs" {
  value = data.aws_availability_zones.available.names
}

output "public_ip" {
  value = aws_instance.web_eu.public_ip
}