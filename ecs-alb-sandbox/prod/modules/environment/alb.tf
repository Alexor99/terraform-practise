resource "aws_lb" "this" {
  name               = "${var.env}-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = var.security_groups_alb
  subnets            = var.public_subnets
}

resource "aws_lb_target_group" "nodejs" {
  name     = "${var.env}-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id      = var.vpc_id
  target_type = "ip"

    health_check {
    path                = "/app"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
    matcher             = "200-399"
  }
}

resource "aws_lb_listener" "https_v2" {
  load_balancer_arn = aws_lb.this.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = var.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nodejs.arn
  }
}

resource "aws_lb_listener_rule" "nodejs_path" {
  listener_arn = aws_lb_listener.https_v2.arn
  priority     = 10

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nodejs.arn
  }

  condition {
    path_pattern {
      values = ["/app*", "/health*"]
    }
  }
}

resource "aws_lb_listener" "http_v2" {
  load_balancer_arn = aws_lb.this.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}