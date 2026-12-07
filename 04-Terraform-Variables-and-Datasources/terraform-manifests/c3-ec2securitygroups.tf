# Create Security Group - SSH Traffic
resource "aws_security_group" "vpc-ssh" {
  name        = "vpc-ssh"
  description = "Dev VPC SSH"

  tags = {
    Name = "vpc-ssh"
  }
}

resource "aws_vpc_security_group_ingress_rule" "vpc-ssh_ipv4" {
  description       = "Allow port 22"
  security_group_id = aws_security_group.vpc-ssh.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "vpc-ssh_egress_ipv4" {
  description       = "Allow all ip and ports outbound"
  security_group_id = aws_security_group.vpc-ssh.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}




# Create Security Group - Web Traffic
resource "aws_security_group" "vpc-web" {
  name        = "vpc-web"
  description = "Dev VPC Web"

  tags = {
    Name = "vpc-web"
  }
}

resource "aws_vpc_security_group_ingress_rule" "vpc-web_http_ipv4" {
  description       = "Allow port 80 inbound"
  security_group_id = aws_security_group.vpc-web.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "vpc-web_https_ipv4" {
  description       = "Allow port 443 inbound"
  security_group_id = aws_security_group.vpc-web.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "vpc-web_egress_ipv4" {
  description       = "Allow all ip and ports outbound"
  security_group_id = aws_security_group.vpc-web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
