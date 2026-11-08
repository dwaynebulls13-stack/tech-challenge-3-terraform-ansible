

# Allocate an Elastic IP for the web server.
resource "aws_eip" "web_server" {
  domain = "vpc"

  tags = {
    Name        = "${var.project_name}-elastic-ip"
    Environment = var.environment
    Project     = var.project_name
  }
}

# Associate the Elastic IP with the Ubuntu EC2 instance.
resource "aws_eip_association" "web_server" {
  instance_id   = aws_instance.web_server.id
  allocation_id = aws_eip.web_server.id
}
