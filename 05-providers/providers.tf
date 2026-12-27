terraform {
  required_version = "~> 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

provider "aws" {
  region = "us-east-1"
  alias  = "us_east_1"
}

resource "aws_s3_bucket" "ap_south_1_bucket" {
  bucket = "random-tf-aws-bucket-123456789"
}

resource "aws_s3_bucket" "us_east_1_bucket" {
  bucket   = "random-tf-aws-bucket-0987654321"
  provider = aws.us_east_1
}