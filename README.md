# Tech Challenge 3 — AWS Infrastructure with Terraform and Ansible

## Project Status

**Deployment Complete — Successfully Tested**

Terraform successfully provisioned the AWS infrastructure, and Ansible configured the EC2 instance and deployed a custom Hello, World! webpage using Nginx.

The website has been verified through a public AWS Elastic IP address.

## Project Overview

This project demonstrates Infrastructure as Code (IaC) and automated configuration management using Terraform, Ansible, and Amazon Web Services (AWS).

Terraform provisions an Ubuntu EC2 instance, private S3 bucket, IAM role and instance profile, security group, Elastic IP address, and manages an HTTP Network ACL rule.

Ansible connects to the EC2 instance over SSH, installs Nginx, ensures the service is running, and deploys a custom HTML webpage.

The completed deployment demonstrates how infrastructure provisioning and application configuration can be automated using code.

## Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Ansible
- Amazon EC2
- Amazon S3
- AWS Identity and Access Management (IAM)
- AWS Security Groups and Network ACLs
- AWS Elastic IP
- Ubuntu Linux
- Nginx
- HTML and CSS
- Git and GitHub
- Visual Studio Code
- Windows PowerShell
- Windows Subsystem for Linux (WSL2)

## AWS Region

**us-east-2 (Ohio)**

## Project Architecture

The deployment follows this workflow:

1. Terraform discovers the existing default VPC and available subnets.
2. Terraform provisions the EC2 instance and supporting AWS resources.
3. Terraform configures the security group and manages the HTTP Network ACL rule.
4. Terraform associates an Elastic IP with the EC2 instance.
5. Ansible connects to EC2 using SSH.
6. Ansible installs Nginx and ensures the service is running and enabled.
7. Ansible deploys the custom Hello, World! HTML webpage.
8. Users access the website through the Elastic IP address.

## Project Structure

```text
tech-challenge-3-terraform-ansible/
|
|-- terraform/
|   |-- .terraform.lock.hcl
|   |-- data.tf
|   |-- ec2.tf
|   |-- elastic_ip.tf
|   |-- iam.tf
|   |-- network_acl.tf
|   |-- outputs.tf
|   |-- providers.tf
|   |-- s3.tf
|   |-- security.tf
|   |-- terraform.tfvars.example
|   |-- variables.tf
|   |-- versions.tf
|
|-- ansible/
|   |-- files/
|   |   |-- index.html
|   |-- install_nginx.yml
|
|-- docs/
|   |-- hello-world-deployment.png
|
|-- .gitignore
|-- README.md
```

The local Ansible inventory, Terraform state, private keys, credentials, and environment-specific variable values are excluded from version control.

## Prerequisites

- AWS account with appropriate permissions
- AWS CLI configured with credentials
- Terraform
- Git
- Visual Studio Code
- Windows PowerShell
- WSL2 with Ubuntu
- Ansible
- Existing EC2 SSH key pair

## Terraform Infrastructure Deployment

### Step 1 — Configure Terraform

Navigate to the Terraform directory:

```powershell
cd terraform
```

Use `terraform.tfvars.example` as a reference to configure local Terraform variables.

### Step 2 — Initialize Terraform

```powershell
terraform init
```

### Step 3 — Validate Configuration

```powershell
terraform validate
```

### Step 4 — Review Infrastructure Plan

```powershell
terraform plan
```

Review the proposed changes before deployment.

### Step 5 — Apply Terraform Configuration

For an appropriately prepared new deployment:

```powershell
terraform apply
```

**Note:** The current deployment includes an existing Network ACL HTTP rule imported into Terraform state. Reproducing the project in another AWS environment requires reviewing the target network configuration and handling pre-existing rules appropriately.

## Ansible Configuration and Deployment

### Step 1 — Open Ubuntu WSL

```powershell
wsl -d Ubuntu-24.04
```

Navigate to the project's `ansible` directory.

### Step 2 — Configure Inventory

Create a local `inventory.ini` containing the EC2 connection details and SSH private key path.

### Step 3 — Verify SSH Connectivity

```bash
ansible webservers -i inventory.ini -m ping
```

A successful response returns `pong`.

### Step 4 — Validate the Playbook

```bash
ansible-playbook -i inventory.ini install_nginx.yml --syntax-check
```

### Step 5 — Deploy Nginx and the Custom Webpage

```bash
ansible-playbook -i inventory.ini install_nginx.yml
```

The playbook:

- Updates Ubuntu package information.
- Installs Nginx.
- Ensures Nginx is running and enabled.
- Copies the custom HTML file to `/var/www/html/index.html`.

## Deployment Verification

### Terraform Verification

Terraform validation completed successfully.

The final Terraform plan reported:

```text
No changes. Your infrastructure matches the configuration.
```

### Ansible Verification

The completed deployment playbook reported:

```text
ok=5
changed=2
unreachable=0
failed=0
```

The custom webpage deployment task completed successfully.

### Website Verification

The custom Hello, World! webpage was successfully accessed through the public Elastic IP.

**Website:** http://77.113.166.109

The page displays:

**Hello, World!**

Tech Challenge 3 - Terraform and Ansible on AWS

This webpage was deployed using Ansible and is hosted on an AWS EC2 instance running Nginx.

## Deployment Screenshot

![Successful Hello World deployment](docs/hello-world-deployment.png)

The screenshot demonstrates successful deployment and browser verification.

## Security Considerations

- SSH access is restricted to an approved IP address.
- HTTP access is allowed on TCP port 80.
- The HTTP Network ACL rule is managed through Terraform.
- The S3 bucket remains private.
- IAM permissions are scoped to project requirements.
- Terraform state files are excluded from Git.
- Private SSH keys and credentials are not committed.
- Environment-specific configuration values are maintained separately.

This demonstration uses HTTP rather than HTTPS. TLS configuration would be an appropriate improvement for a production deployment.

## Key Skills Demonstrated

- Infrastructure as Code using Terraform
- AWS EC2 provisioning
- IAM role and instance profile configuration
- S3 storage configuration
- Security group and Network ACL management
- Elastic IP association
- Linux server configuration
- Ansible playbook development
- Automated Nginx installation
- Automated HTML webpage deployment
- Terraform state management and resource import
- Git and GitHub version control
- Infrastructure and application verification

## Submission

The project is maintained in a private GitHub repository for review by the assigned mentor.

The submission includes:

- Terraform configuration files
- Ansible playbook and custom HTML webpage
- Project README documentation
- Deployment screenshot
- Working website URL

## Author

Dwayne Bulls

## Challenge

Cloud Engineer Coding Challenge 3 — Infrastructure as Code with Terraform and Ansible