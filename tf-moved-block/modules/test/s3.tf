resource "aws_s3_bucket" "testmodule" {
  bucket = var.bucket_name
}

variable "bucket_name" {
  type = string
}