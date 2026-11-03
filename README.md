 
 
# Tech Challenge 3 — AWS Infrastructure with Terraform and Ansible

## Project Status

**In Progress**

## Project Overview

This project demonstrates Infrastructure as Code (IaC) and configuration management using Terraform, Ansible, and Amazon Web Services (AWS).

Terraform will provision the AWS infrastructure, including an EC2 instance, S3 bucket, IAM role, security group, and Elastic IP address.

Ansible will configure the EC2 instance by installing Nginx and deploying a simple web page that displays "Hello, World!".

The goal is to demonstrate automated, repeatable, and secure cloud infrastructure deployment.

## Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Ansible
- Amazon EC2
- Amazon S3
- AWS Identity and Access Management (IAM)
- AWS Security Groups
- AWS Elastic IP
- Ubuntu Linux
- Nginx Web Server
- Git and GitHub
- Visual Studio Code
- Windows PowerShell
- Windows Subsystem for Linux (WSL2)

## AWS Region

The project will be deployed in:

**us-east-2 (Ohio)**

## Project Architecture

The planned deployment workflow is:

1. Terraform provisions AWS infrastructure.
2. AWS creates the EC2 instance and supporting resources.
3. Terraform associates an Elastic IP with EC2.
4. Ansible connects to EC2 using SSH.
5. Ansible installs and configures Nginx.
6. Ansible deploys the Hello, World! web page.
7. The website becomes accessible through the Elastic IP address.

## Project Structure

```text
tech-challenge-3-terraform-ansible/
|
|-- terraform/
|   |-- .gitkeep
|
|-- ansible/
|   |-- .gitkeep
|
|-- docs/
|   |-- .gitkeep
|
|-- .gitignore
|-- README.md
```

Additional Terraform and Ansible files will be added as the project progresses.

## Prerequisites

The following tools are required:

- An AWS account with appropriate permissions
- AWS CLI
- Terraform
- Git
- Visual Studio Code
- Windows PowerShell
- WSL2 with Ubuntu
- Ansible
- An SSH key pair for EC2 access

## Planned Deployment Process

### Step 1 — Provision Infrastructure

Use Terraform to create:

- Ubuntu EC2 instance
- Private S3 bucket
- IAM role and instance profile
- Security group
- Elastic IP address and association

### Step 2 — Configure EC2

Use Ansible to:

- Connect to EC2 using SSH
- Install Nginx
- Enable and start the Nginx service
- Deploy the Hello, World! web page

### Step 3 — Verify Deployment

Verify that:

- Terraform successfully provisions AWS resources
- Ansible completes the configuration
- Nginx is running
- The web page displays Hello, World!
- The website is accessible through the Elastic IP

## Website URL

The website URL will be added after deployment.

Expected format:

http://YOUR-ELASTIC-IP

## Security Considerations

- SSH access will be restricted to a trusted IP address.
- HTTP access will be allowed on port 80.
- The S3 bucket will remain private.
- IAM permissions will follow the principle of least privilege.
- Sensitive files and credentials will not be committed to GitHub.
- Terraform state files will be excluded from version control.

## Deployment Instructions

Detailed Terraform and Ansible installation, configuration, deployment, and verification instructions will be added as the project is completed and tested.

## Documentation

The `docs/` directory will contain screenshots and other evidence of successful deployment.

## Submission

The completed project will be submitted through a private GitHub repository shared with the assigned mentor.

The submission will include:

- Terraform configuration files
- Ansible configuration files and playbooks
- Complete README documentation
- A working Hello, World! website URL
- Deployment verification evidence

## Author

Dwayne Bulls

## Challenge

Cloud Engineer Coding Challenge 3 — Infrastructure as Code with Terraform and Ansible
