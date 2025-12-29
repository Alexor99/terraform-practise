# moved {
#     from = aws_s3_bucket.test_bucket
#     to   = aws_s3_bucket.test_bucket123
# }


moved {
    from = aws_s3_bucket.test_bucket123
    to   = module.test.aws_s3_bucket.testmodule
}

module "test" {
  source      = "./modules/test"
  bucket_name = "test-uov-bucket1008"
}