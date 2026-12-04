

resource "aws_s3_bucket" "my-simon-bucket" {
  bucket = "my-simon-bucket-123456789"
  tags = {
    Environment      = "production"
    CreatedBy = "terraform"
  }

  lifecycle {
    ignore_changes= [tags]
  }
}


resource "aws_s3_bucket_ownership_controls" "example" {
  bucket = aws_s3_bucket.my-simon-bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}


resource "aws_s3_bucket_acl" "my-simon-bucket-acl" {
  depends_on = [aws_s3_bucket_ownership_controls.example]
  bucket     = aws_s3_bucket.my-simon-bucket.id
  acl        = "private"
}