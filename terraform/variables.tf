

variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Name used to identify project resources"
  type        = string
  default     = "tech-challenge-3"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of an existing AWS EC2 key pair"
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "Public IPv4 address allowed to connect through SSH, using /32"
  type        = string
}

variable "http_port" {
  description = "Port used to access the Nginx web server"
  type        = number
  default     = 80
}

variable "http_allowed_cidr" {
  description = "IPv4 network allowed to access the website"
  type        = string
  default     = "0.0.0.0/0"
}

variable "environment" {
  description = "Environment name used for resource tagging"
  type        = string
  default     = "dev"
}
