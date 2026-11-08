

# Manage the existing HTTP rule in the Network ACL
# associated with our EC2 instance's subnet.

resource "aws_network_acl_rule" "http" {
  network_acl_id = one(data.aws_network_acls.web_server.ids)

  rule_number = 103
  protocol    = "tcp"
  rule_action = "allow"
  egress      = false

  cidr_block = var.http_allowed_cidr
  from_port  = var.http_port
  to_port    = var.http_port
}
