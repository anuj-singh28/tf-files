terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region     = "ap-south-1"
  access_key = var.access_key
  secret_key = var.secret_key
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "course-bucket449"
  tags = {
    "num" = var.num_var
  }
}

resource "aws_instance" "ezio" {
  ami           = "ami-07a00cf47dbbc844c"
  instance_type = "t3.micro"
  tags = {
    "num" = var.num_var
  }
  key_name = "course-anuj"
}
