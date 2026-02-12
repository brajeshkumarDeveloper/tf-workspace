provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
    # ami           = "ami-0b6c6ebed2801a5cb"
    # instance_type = "t3.micro"
    ami = var.ami
    instance_type = var.instance_type
  
}

variable "ami" {  
  description = "This is AMI for the instance"
}

variable "instance_type" {
  description = "This is instance_type for the instance"
}