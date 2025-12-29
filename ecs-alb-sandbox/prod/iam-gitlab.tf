resource "aws_iam_user" "gitlab" {
  name = "gitlab-ci"
}

resource "aws_iam_policy" "gitlab_full_access" {
  name   = "GitLabFullAccess"
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect   = "Allow",
        Action   = "*",
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_user_policy_attachment" "gitlab_full_access_attach" {
  user       = aws_iam_user.gitlab.name
  policy_arn = aws_iam_policy.gitlab_full_access.arn
}

resource "aws_iam_access_key" "gitlab" {
  user = aws_iam_user.gitlab.name
}