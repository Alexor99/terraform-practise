resource "aws_security_group" "sg_web_ap" {
  name        = "sg_web_ap"
  description = "sg_web_ap"
  vpc_id      = module.vpc_ap.vpc_id
  # provider = aws.ap

  tags = {
    Name = "sg_web_ap"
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

  # provider = aws.ap

  for_each = {
    0 = { from_port = 80, to_port = 80 }
    1 = { from_port = 22, to_port = 22 }
    2 = { from_port = 8080, to_port = 8080 }
  }

  security_group_id = aws_security_group.sg_web_ap.id
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  ip_protocol       = "tcp"
  prefix_list_id = aws_ec2_managed_prefix_list.office_ips.id
}


resource "aws_vpc_security_group_egress_rule" "allowAllOutbound_ipv4" {
  # provider = aws.ap
  security_group_id = aws_security_group.sg_web_ap.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
