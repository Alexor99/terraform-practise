resource "aws_security_group" "sg" {
  name        = "sg"
  description = "sg"
  vpc_id      = module.vpc.vpc_id

  tags = {
    Name = "sg"
  }
}

resource "aws_ec2_managed_prefix_list" "office_ips" {
  name           = "office_ips"
  address_family = "IPv4"
  max_entries    = 5

  dynamic "entry" {
    for_each = local.office_ips
    content {
      cidr = entry.value
    }
  }
}

resource "aws_vpc_security_group_ingress_rule" "inbound" {

  for_each = {
    0 = { from_port = 5432, to_port = 5432 }
  }

  security_group_id = aws_security_group.sg.id
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  ip_protocol       = "tcp"
  prefix_list_id    = aws_ec2_managed_prefix_list.office_ips.id
}


resource "aws_vpc_security_group_egress_rule" "allowAllOutbound_ipv4" {
  security_group_id = aws_security_group.sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}