# Terraform Modules - S3 Bucket Practice

This project shows how to create reusable Terraform modules using LocalStack (fake AWS on port 4566).

## What I Built
- 1 reusable module: `modules/s3-bucket`
- 2 buckets from same module: `hr_lake` and `sales_lake`
- Total 7 resources: 2 buckets + 5 objects

## Structure
- terraform-moduels/
  .main.tf
  .variables.tf
  .outputs.tf
  modules/
   s3-bucket/
   .main.tf
   .variables.tf
   .outputs.tf
   