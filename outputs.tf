output "sales_bucket" {
  value = module.sales_lake.bucket_name
}
output "hr_lake" {
  value = module.hr_lake.bucket_name
}

output "welcome_key" {
  value = module.welcome_file.file_key
}