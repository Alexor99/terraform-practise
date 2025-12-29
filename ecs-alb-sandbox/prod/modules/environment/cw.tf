# resource "aws_cloudwatch_log_group" "nodejs" {
#   name              = "/ecs/nodejs-task-${var.env}"
#   retention_in_days = 7
# }