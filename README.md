i# Terraform AWS EC2 Setup

This repository contains Terraform configuration to provision two EC2 instances on AWS:
- One Ubuntu instance
- One Amazon Linux instance

Each instance is deployed using `for_each` and runs a separate user data script.

## Features
- Uses Terraform `for_each` for multiple EC2 instances
- Separate AMIs for Ubuntu and Amazon Linux
- Different startup scripts using `webscript.sh` and `webscript2.sh`
- Custom security group with HTTP, HTTPS, and SSH access
- Outputs public IP addresses of both instances

## Files Overview
- main.tf – Provider and core configuration
- ec2.tf – Security group and EC2 instance resources
- variable.tf – Input variables
- webscript.sh – User data script for Ubuntu
- webscript2.sh – User data script for Amazon Linux
- .gitignore – Excludes sensitive and Terraform-generated files

## Prerequisites
- Terraform installed
- AWS account
- Configured AWS credentials
- Existing EC2 key pair

## How to Use

terraform init  
terraform plan  
terraform apply  

To destroy all resources:

terraform destroy

## Security Note
Private key files and Terraform state files are excluded from this repository for security reasons.

## Author
Saurav Kumar
