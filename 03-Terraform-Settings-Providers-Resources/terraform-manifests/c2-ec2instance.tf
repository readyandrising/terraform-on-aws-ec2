# Resource: EC2 Instance
resource "aws_instance" "myec2vm" {
  ami           = "ami-000d209a4fc9822c4" # Amazon Linux in us-east-1, update as per your region
  instance_type = "t3.micro"
  user_data = file("${path.module}/app1-install.sh")
  tags = {
    "Name" = "EC2 Demo"
  }
}