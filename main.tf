terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket = "syedmuzammil-terraform-state"
    key    = "terraform.tfstate"
    region = "us-east-1"
    endpoints = {
      s3 = "http://localhost:4566"

    }

    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
    use_path_style              = true
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  endpoints {
    s3 = "http://localhost:4566"
  }
}

module "sales_lake" {
  source      = "./modules/s3-bucket"
  bucket_name = "yourname-sales-lake-2026"
  environment = "prod"
}

module "hr_lake" {
  source      = "./modules/s3-bucket"
  bucket_name = "yourname-hr-lake-2026"
  stages      = ["raw", "final"]
}

module "welcome_file" {
  source    = "./modules/s3-file"
  bucket_id = module.sales_lake.bucket_name
  key       = "welcome.txt"
  content   = "Welcome to the sales data lake"
}