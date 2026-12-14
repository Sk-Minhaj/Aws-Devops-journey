# dev infrastructure

module "dev-infra" {
  source        = "./infra-app"
  env           = "dev"
  instance_type = "t3.micro"
  ec2_ami_id    = "ami-062900c135ab91582" # Amazon Linux
}