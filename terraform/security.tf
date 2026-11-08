

# Security group for the Nginx EC2 web server.
resource "aws_security_group" "web_server" {
  name_prefix = "${var.project_name}-web-"
  description = "Security group for Tech Challenge 3 Nginx server"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    Name        = "${var.project_name}-web-sg"
    Environment = var.environment
    Project     = var.project_name
  }
}

# Allow SSH only from the approved public IPv4 address.
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.web_server.id

  description = "Allow SSH from approved IP address"
  cidr_ipv4   = var.ssh_allowed_cidr
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
}

# Allow public HTTP access to the Nginx website.
resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.web_server.id

  description = "Allow HTTP access to Nginx"
  cidr_ipv4   = var.http_allowed_cidr
  from_port   = var.http_port
  to_port     = var.http_port
  ip_protocol = "tcp"
}

# Allow the server to initiate outbound IPv4 connections.
resource "aws_vpc_security_group_egress_rule" "outbound" {
  security_group_id = aws_security_group.web_server.id

  description = "Allow outbound IPv4 traffic"
  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"
}
