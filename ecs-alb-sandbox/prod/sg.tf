resource "aws_security_group" "alb_sg" {
  name        = "alb-sg"
  description = "alb-sg"
  vpc_id      = module.vpc.vpc_id
}

resource "aws_security_group" "ecs_sg" {
  name   = "ecs-sg"
  vpc_id = module.vpc.vpc_id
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

resource "aws_vpc_security_group_ingress_rule" "alb_inbound" {

  for_each = {
    0 = { from_port = 80, to_port = 80 }
    1 = { from_port = 443, to_port = 443 }
  }

  security_group_id = aws_security_group.alb_sg.id
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  ip_protocol       = "tcp"
  prefix_list_id    = aws_ec2_managed_prefix_list.office_ips.id
}

resource "aws_vpc_security_group_egress_rule" "alb_outbound_all" {
  security_group_id = aws_security_group.alb_sg.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "ecs_from_alb_inbound" {

  for_each = {
    0 = { from_port = 80, to_port = 80 }
  }
  security_group_id            = aws_security_group.ecs_sg.id
  from_port                    = each.value.from_port
  to_port                      = each.value.to_port
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.alb_sg.id
}

resource "aws_vpc_security_group_egress_rule" "ecs_outbound" {
  provider          = aws.prod
  security_group_id = aws_security_group.ecs_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

