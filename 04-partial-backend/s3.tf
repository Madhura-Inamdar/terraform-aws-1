resource "random_id" "aws_s3_bucket_suffix" {
  byte_length = 6
}

resource "aws_s3_bucket" "s3_bucket_random" {
  bucket = "s3-bucket-random-partial-backend-${random_id.aws_s3_bucket_suffix.hex}"
}

output "s3_bucket_name" {
  value = aws_s3_bucket.s3_bucket_random.bucket
}