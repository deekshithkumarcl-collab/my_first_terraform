# 1. Specify the AWS Provider
provider "aws" {
  region = "us-east-1" 
}

# 2. Create an EC2 Instance
resource "aws_instance" "my_first_server" {
  ami           = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS AMI (Region-specific)
  instance_type = "t2.micro"              # Free-tier eligible

  tags = {
    Name = "Terraform-Zero-To-Hero"
  }
}