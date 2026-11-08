

# Display the EC2 instance ID.
output "ec2_instance_id" {
  description = "ID of the Ubuntu EC2 web server"
  value       = aws_instance.web_server.id
}

# Display the Elastic IP address.
output "elastic_ip" {
  description = "Stable public IPv4 address of the web server"
  value       = aws_eip.web_server.public_ip
}

# Display the website URL.
output "website_url" {
  description = "HTTP URL of the Nginx website"
  value       = "http://${aws_eip.web_server.public_ip}"
}

# Display the S3 bucket name.
output "s3_bucket_name" {
  description = "Name of the private project S3 bucket"
  value       = aws_s3_bucket.project_bucket.id
}

# Display the IAM role name.
output "iam_role_name" {
  description = "IAM role assigned to the EC2 instance"
  value       = aws_iam_role.ec2_s3_role.name
}

# Display the SSH connection command for Ubuntu.
output "ssh_command" {
  description = "SSH command to connect to the Ubuntu EC2 instance"
  value       = "ssh -i ~/.ssh/MyUbuntuKey.pem ubuntu@${aws_eip.web_server.public_ip}"
}
