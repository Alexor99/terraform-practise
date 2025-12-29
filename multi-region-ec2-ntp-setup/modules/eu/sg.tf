resource "aws_security_group" "sg_web_eu" {
  name        = "sg_web_eu"
  description = "sg_web_eu"
  vpc_id      = module.vpc_eu.vpc_id
  provider    = aws.eu

  tags = {
    Name = "sg_web_eu"
  }
}

resource "aws_ec2_managed_prefix_list" "office_ips" {
  name = "office_ips"
  address_family = "IPv4"
  max_entries = 5

  entry {
    cidr = "95.x.x.x/32"
  }
  entry {
    cidr = "96.x.x.x/32"
  }
}

resource "aws_vpc_security_group_ingress_rule" "inbound" {

  provider = aws.eu

  for_each = {
    0 = { from_port = 80, to_port = 80 }
    1 = { from_port = 22, to_port = 22 }
    2 = { from_port = 8080, to_port = 8080 }
  }

  security_group_id = aws_security_group.sg_web_eu.id
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  ip_protocol       = "tcp"
  prefix_list_id = aws_ec2_managed_prefix_list.office_ips.id
}


resource "aws_vpc_security_group_egress_rule" "allowAllOutbound_ipv4" {
  provider          = aws.eu
  security_group_id = aws_security_group.sg_web_eu.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
