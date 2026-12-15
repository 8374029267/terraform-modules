variable "bucket_name" {
    type = string
  
}
variable "stages" {
  type = list(string)
  default = ["raw","clean","final"]
}