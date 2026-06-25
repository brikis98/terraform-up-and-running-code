terraform {
  required_version = ">= 1.0.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

resource "aws_instance" "SS-OUROB001" {
  ami           = "ami-0ae452a0c234d1923"
  instance_type = "t2.micro"

  tags = {
    Name = "OURO_SingleServer"
  }
}

