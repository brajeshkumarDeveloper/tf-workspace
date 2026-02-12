provider "aws" {
  region = "us-east-1"
}

variable "ami" {
  description = "This is AMI for the instance"
}

variable "instance_type" {
  description = "This is instance_type for the instance"
  type = map(string)
  default = {
    "dev" = "t3.micro"
    "stage"="t3.small"
    "prod"="m7i-flex.large"

  }
}

# resource "aws_instance" "example" {
#     # ami           = "ami-0b6c6ebed2801a5cb"
#     # instance_type = "t3.micro"
#     ami = var.ami
#     instance_type = var.instance_type
  
# }

module "ec2_instance" {
  source = "./modules/ec2_instance"
  ami = var.ami
  instance_type = lookup(var.instance_type, terraform.workspace, "t3.micro")
  # var.instance_type
}