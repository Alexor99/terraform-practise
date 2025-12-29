resource "aws_ecr_repository" "nodejs_v2" {
  name = "nodejs-app-${var.env}"
}

resource "aws_ecr_lifecycle_policy" "cleanup" {
  repository = aws_ecr_repository.nodejs_v2.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description  = "Cleanup imageCountMoreThan retain_count"
        selection = {
          tagStatus     = "any"
          countType     = "imageCountMoreThan"
          countNumber   = local.retain_count
        }
        action = {
          type = "expire"
        }
      }
    ]
  })
}