terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.2"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
  #            977099004689
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
  key_name = "iac-alura"
  # user_data = <<-EOF
  #               #!/bin/bash
  #               cd /home/ubuntu
  #               echo "<!DOCTYPE html>
  #                     <html lang="pt_br">
  #                     <head>
  #                       <meta charset="UTF-8">
  #                       <meta name="viewport" content="width=device-width, initial-scale=1.0">
  #                       <title>Estudo do Terraform</title>
  #                     </head>
  #                     <body>
  #                       <h1>Feito no Terraform</h1>
  #                     </body>
  #                     </html>" > index.html
  #               nohup busybox httpd -f -p 8080
  #               EOF
  tags = {
    Name = "Terraform Ansible Python"
  }
}

provider "aws" {
  region = "us-east-1"
}
