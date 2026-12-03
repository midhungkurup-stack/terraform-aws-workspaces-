provider "aws" {
  region = var.aws_region
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  tags = {
    Name        = "AppServer-${terraform.workspace}"
    Environment = var.environment
    Workspace   = terraform.workspace
    ManagedBy   = "Terraform"
  }
}

output "active_workspace" {
  value = terraform.workspace
}

output "instance_id" {
  value = aws_instance.app_server.id
}

output "instance_type" {
  value = aws_instance.app_server.instance_type
}
