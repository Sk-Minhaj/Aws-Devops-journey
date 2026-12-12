terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.73.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_ecr_repository" "my_nginx_site" {
  name         = "my-nginx-site"
  force_delete = true
}

output "repository_url" {
  value = aws_ecr_repository.my_nginx_site.repository_url
}