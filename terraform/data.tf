
# Look up the existing default VPC in the configured AWS region.
data "aws_vpc" "default" {
  default = true
}

# Find available subnets inside the default VPC.
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

# Find the Network ACL associated with our EC2 subnet.
data "aws_network_acls" "web_server" {
  vpc_id = data.aws_vpc.default.id

  filter {
    name   = "association.subnet-id"
    values = [aws_instance.web_server.subnet_id]
  }
}
