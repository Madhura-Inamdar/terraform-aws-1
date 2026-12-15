terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.37.0"
    }
  }
}

# Actively managed by Terraform project
resource "aws_s3_bucket" "my_bucket" {
  bucket = var.bucket_name
}

# Managed somewhere else, but we want to reference it in our Terraform project
data "aws_s3_bucket" "my_bucket_data" {
  bucket = "not-managed-by-us"
}

variable "bucket_name" {
  type        = string
  description = "My variable for bucket name"
  default     = "my_default_bucket_name"
}

output "bucket_id" {
  value = aws_s3_bucket.my_bucket.id
}

locals {
  local_example = "This is a local variable example"
}

module "my_module" {
  source = "./module-example"
}
