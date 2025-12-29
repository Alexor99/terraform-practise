variable "env" {}
variable "domain" {}
variable "certificate_arn" {}
variable "vpc_id" {}
variable "public_subnets" {type = list(string)}
variable "private_subnets" {type = list(string)}
variable "security_groups_alb" {type = list(string)}
variable "security_groups_ecs" {type = list(string)}
variable "zone_id" {}
variable "account_id" {}
variable "image_tag" {
  default = "latest"
}
variable execution_role_arn {}
variable task_role_arn {}
