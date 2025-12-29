resource "aws_instance" "web_ap" {
  # count                  = 3
  ami                         = var.ami_id_ap
  instance_type               = "t2.small"
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.sg_web_ap.id]
  availability_zone           = module.vpc_ap.azs[0]
  user_data                   = var.user_data
  subnet_id                   = module.vpc_ap.public_subnets[0]
  associate_public_ip_address = true
  user_data_replace_on_change = true
  iam_instance_profile        = aws_iam_instance_profile.ssm_instance_profile.name
  depends_on                  = [aws_iam_instance_profile.ssm_instance_profile]

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "web_ap"
  }
}


data "aws_availability_zones" "available" {
  state = "available"
}

output "available_azs" {
  value = data.aws_availability_zones.available.names
}

output "ec2_user_data" {
  value = var.user_data
}

output "public_ip" {
  value = aws_instance.web_ap.public_ip
}