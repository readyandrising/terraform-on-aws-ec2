# Resource: EC2 Instance
resource "aws_instance" "myec2vm" {
  ami                    = data.aws_ami.amzlinux.id
  instance_type          = var.instance_type #for single variable
  #instance_type          = var.instance_types_list[1] #for list
  #instance_type          = var.instance_types_map["prod"] #for map
  user_data              = file("${path.module}/app1-install.sh")
  key_name               = var.instance_keypair
  vpc_security_group_ids = [aws_security_group.vpc-ssh.id, aws_security_group.vpc-web.id]
  count = 2
  tags = {
    "Name" = "Count Demo-${count.index}"
  }
}

