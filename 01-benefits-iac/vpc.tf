terraform {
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

resource "aws_vpc" "demo_vpc_tf" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "Terraform VPC"
  }
}

resource "aws_subnet" "public_subnet_tf" {
  vpc_id     = aws_vpc.demo_vpc_tf.id
  cidr_block = "10.0.0.0/24"

  tags = {
    Name = "Terraform Public Subnet"
  }
}

resource "aws_subnet" "private_subnet_tf" {
  vpc_id     = aws_vpc.demo_vpc_tf.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "Terraform Private Subnet"
  }
}

resource "aws_internet_gateway" "igw_tf" {
  vpc_id = aws_vpc.demo_vpc_tf.id

  tags = {
    Name = "Terraform Internet Gateway"
  }
}

resource "aws_route_table" "public_rtb_tf" {
  vpc_id = aws_vpc.demo_vpc_tf.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_tf.id
  }

  tags = {
    Name = "Terraform Public Route Table"
  }
}

resource "aws_route_table_association" "public_rta_tf" {
  subnet_id      = aws_subnet.public_subnet_tf.id
  route_table_id = aws_route_table.public_rtb_tf.id
}