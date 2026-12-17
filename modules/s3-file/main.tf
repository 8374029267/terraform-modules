resource "aws_s3_object" "this" {
  bucket  = var.bucket_id
  key     = var.key
  content = var.content

  lifecycle {
    prevent_destroy = true
  }
}