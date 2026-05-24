provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "sg" {
  name = "devops-sg"

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "server" {
  ami = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"
  key_name = "ravi"
  vpc_security_group_ids = [aws_security_group.sg.id]

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install docker -y
              service docker start
              usermod -aG docker ec2-user
              yum install git -y
              EOF

  tags = {
    Name = "devops-free-server"
  }
}

output "public_ip" {
  value = aws_instance.server.public_ip
}
