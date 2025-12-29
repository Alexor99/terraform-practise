resource "aws_ecs_cluster" "this" {
  name = "${var.env}-sandbox-cluster"
}

resource "aws_ecs_service" "nodejs" {
  name            = "nodejs-service-${var.env}"
  cluster         = aws_ecs_cluster.this.id
  task_definition = aws_ecs_task_definition.nodejs.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets = var.private_subnets
    security_groups  = var.security_groups_ecs
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.nodejs.arn
    container_name   = "nodejs-app"
    container_port   = 80
  }

  depends_on = [aws_lb_listener.http_v2]

    lifecycle {
    ignore_changes = [
      task_definition
    ]
  }
}

resource "aws_ecs_task_definition" "nodejs" {
  family                   = "nodejs-task-${var.env}"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = var.execution_role_arn
  task_role_arn            = var.task_role_arn

  container_definitions = jsonencode([
    {
      name      = "nodejs-app"
      # terraform will rewrite LATEST tag, the same revision so task-definition the same too.
      # image     = "${var.account_id}.dkr.ecr.us-east-1.amazonaws.com/nodejs-app:latest"
      # terraform will see a drift, creates new revision and new task-definition on each build.
      image     = "${var.account_id}.dkr.ecr.us-east-1.amazonaws.com/nodejs-app:${var.image_tag}"
      essential = true
      portMappings = [
        {
          containerPort = 80
          protocol      = "tcp"
        }
      ]
      # For logging to CW log-group
      # "logConfiguration" : {
      #   "logDriver" : "awslogs",
      #   "options" : {
      #     "awslogs-group" : "/ecs/nodejs-task-${var.env}",
      #     "awslogs-region" : "us-east-1",
      #     "awslogs-stream-prefix" : "nodejs"
      #   }
      # }
      environment = [
        {
          name  = "ENV"
          value = var.env
        }
      ]
    }
  ])

  lifecycle {
    ignore_changes = [
      container_definitions,
    ]
  }
}