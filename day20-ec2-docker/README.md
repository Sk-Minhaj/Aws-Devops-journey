# Day 20 - Run Docker Image on EC2

## What I did
- Created EC2 + security group (ports 22, 80) with Terraform module
- Installed Docker on EC2 using an Ansible playbook
- Created IAM role + instance profile so EC2 can pull from ECR (no keys stored)
- Logged in to ECR, pulled my-nginx-site:1.0 and ran it on port 80

## Commands
aws ecr get-login-password --region ap-southeast-2 | docker login --username AWS --password-stdin <account-id>.dkr.ecr.ap-southeast-2.amazonaws.com
docker pull <account-id>.dkr.ecr.ap-southeast-2.amazonaws.com/my-nginx-site:1.0
docker run -d --name web -p 80:80 <account-id>.dkr.ecr.ap-southeast-2.amazonaws.com/my-nginx-site:1.0

## Result
Browser shows "Hello from Docker!" on the EC2 public IP.