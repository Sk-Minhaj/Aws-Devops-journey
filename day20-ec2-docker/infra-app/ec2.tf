resource "aws_instance" "my_ec2" {
    ami = "${var.ec2_ami_id}"
    instance_type = "${var.instance_type}"
    vpc_security_group_ids = [aws_security_group.day20_sg.id]
    key_name= "devops-key"
    iam_instance_profile = aws_iam_instance_profile.day20_profile.name
    tags = {
       Name = "${var.env}-infra-app-instance"
       Environment = "${var.env}"
    }
}

# security group

resource "aws_security_group" "day20_sg" {
  name        = "${var.env}-infra-app-day20-sg"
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

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_iam_role" "day20_role" {
  name = "${var.env}-infra-app-ecr-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}

resource "aws_iam_instance_profile" "day20_profile" {
  name = "${var.env}-infra-app-profile"
  role = aws_iam_role.day20_role.name
}

resource "aws_iam_role_policy_attachment" "day20_ecr_read" {
  role       = aws_iam_role.day20_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}