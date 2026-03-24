resource "aws_s3_bucket" "multienv_bucket" {
  bucket = var.bucket_name

  tags = merge(
    var.common_tags,
    {
      Name = "${var.environment}-bucket"
    }
  )
}