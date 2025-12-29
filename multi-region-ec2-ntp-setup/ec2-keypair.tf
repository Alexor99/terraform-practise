resource "aws_key_pair" "ec2_keypair_eu" {
  provider   = aws.eu
  key_name   = "my-ec2-key"
  public_key = file(var.ssh_public_key_path)
}

resource "aws_key_pair" "ec2_keypair_ap" {
  provider   = aws.ap
  key_name   = "my-ec2-key"
  public_key = file(var.ssh_public_key_path)
}
