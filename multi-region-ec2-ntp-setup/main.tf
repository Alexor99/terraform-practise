module "web_eu" {
  source = "./modules/eu"

  providers = {
    aws = aws.eu
  }

  ami_id_eu = data.aws_ami.ubuntu.id
  key_name  = aws_key_pair.ec2_keypair_eu.key_name
  user_data = file("files/user-data.sh")
}

module "web_ap" {
  source = "./modules/ap"

  providers = {
    aws = aws.ap
  }

  ami_id_ap = data.aws_ami.amazon_linux.id
  key_name  = aws_key_pair.ec2_keypair_ap.key_name
  user_data = file("files/user-data.sh")
}

resource "random_password" "gen_random_pass" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
  keepers = {
    keeper1 = var.env
  }
}

resource "aws_ssm_parameter" "pass" {
  provider = aws.eu
  name     = "/prod/mysql"
  type     = "SecureString"
  value    = random_password.gen_random_pass.result
}

# aws ec2 describe-availability-zones --region us-east-1 --query "AvailabilityZones[*].{Name:ZoneName, ZoneId:ZoneId}" --output table

output "web_eu_public_ip" {
  value = module.web_eu.public_ip
}

output "web_ap_public_ip" {
  value = module.web_ap.public_ip
}