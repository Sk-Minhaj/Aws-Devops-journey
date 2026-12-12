# Day 19 - Push Docker Image to AWS ECR

## What I did
1. Created ECR repo with Terraform (main.tf)
2. Logged in to ECR using AWS CLI
3. Tagged and pushed the image

## Commands used
terraform init
terraform apply
aws ecr get-login-password --region ap-southeast-2 | docker login --username AWS --password-stdin <account-id>.dkr.ecr.ap-southeast-2.amazonaws.com
docker tag irfanfine/my-nginx-site:1.0 <account-id>.dkr.ecr.ap-southeast-2.amazonaws.com/my-nginx-site:1.0
docker push <account-id>.dkr.ecr.ap-southeast-2.amazonaws.com/my-nginx-site:1.0

## Result
Image my-nginx-site:1.0 is stored in a private ECR repository.