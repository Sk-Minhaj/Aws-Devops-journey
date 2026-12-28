resource "aws_instance" "my_ec2"{
    ami = "${var.ec2_ami_id}"
    instance_type = "${var.instance_type}"
    vpc_security_group_ids = [aws_security_group.day22_sg.id]
    key_name = "devops-key"

    root_block_device{
      volume_size = 20
    }

    tags ={
        Name = "${var.env}-jenkins-server-instance"
        Environment = "${var.env}"
    }
}

# security group

resource "aws_security_group" "day22_sg" {
  name        = "${var.env}-infra-app-day22-sg"
  description = "Allow SSH and HTTP"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

    ingress {
    description = "Jenkins UI"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}