terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.74.0"
    }
  }
}

# Provider Block
provider "aws" {
# profile = "default" # AWS Credentials Profile configured on your local desktop terminal  $HOME/.aws/credentials
  region  = "us-east-1"
}

# Resource Block
resource "aws_instance" "myec2vm" {
  ami           = "ami-000d209a4fc9822c4" # Amazon Linux in us-east-1, update as per your region
  instance_type = "t3.micro"
}
