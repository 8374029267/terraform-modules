variable "bucket_name" {
  type        = string
  description = "Globally unique name of the bucket"
}

variable "stages" {
  type        = list(string)
  description = "List of data stages to create"
  default     = ["raw", "clean", "final"]
}

variable "environment" {
  type        = string
  description = "Where this bucket is used: dev, test or prod"
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environment must be dev, test or prod."
  }
}