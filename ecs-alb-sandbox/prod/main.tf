# module "prod" {
#     source = "./modules/environment"
#     env = "prod"
#     domain = "prod.${aws_route53_zone.sandbox.name}"

#     certificate_arn = aws_acm_certificate.wildcard.arn

#     execution_role_arn       = aws_iam_role.ecs_task_execution.arn
#     task_role_arn            = aws_iam_role.ecs_task.arn

#     vpc_id          = module.vpc.vpc_id
#     public_subnets         = module.vpc.public_subnets
#     private_subnets         = module.vpc.private_subnets
#     security_groups_alb = [aws_security_group.alb_sg.id]
#     security_groups_ecs  = [aws_security_group.ecs_sg.id]

#     zone_id = aws_route53_zone.sandbox.zone_id

#     account_id = var.account_id
# }

module "dev" {
    source = "./modules/environment"
    env = "dev"
    domain = "dev.${aws_route53_zone.sandbox.name}"

    certificate_arn = aws_acm_certificate.wildcard.arn

    execution_role_arn       = aws_iam_role.ecs_task_execution.arn
    task_role_arn            = aws_iam_role.ecs_task.arn

    vpc_id          = module.vpc.vpc_id
    public_subnets         = module.vpc.public_subnets
    private_subnets         = module.vpc.private_subnets
    security_groups_alb = [aws_security_group.alb_sg.id]
    security_groups_ecs  = [aws_security_group.ecs_sg.id]

    zone_id = aws_route53_zone.sandbox.zone_id

    account_id = var.account_id
}