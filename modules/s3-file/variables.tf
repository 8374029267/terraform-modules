variable "bucket_id" {
  type        = string
  description = "Name of the bucket to put the file in"
}
variable "key" {
  type        = string
  description = "Path of the file inside the bucket"
}
variable "content" {
  type        = string
  description = "Text inside the file"
}