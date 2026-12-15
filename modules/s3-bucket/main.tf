resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  tags = {
    Environment = var.environment
  }
}

resource "aws_s3_object" "stage_files" {
  for_each = toset(var.stages)
  bucket   = aws_s3_bucket.this.id
  key      = "${each.key}/info.txt"
  content  = "Stage: ${each.key}"
}