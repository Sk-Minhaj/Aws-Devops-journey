# Dev infrastructure

module "Any_name" {
  source        = "./jenkins-server"
  env           = "dev"
  instance_type = "t3.small"
  ec2_ami_id    = "ami-062900c135ab91582" # Amazon Linux
}