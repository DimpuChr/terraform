provider "aws" {
  region = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "EC2 AMI ID"
  type        = string
  default     = "ami-0dee22c13ea7a9a67"
}
resource "aws_instance" "my_ec2" {
  ami           = var.ami_id # Amazon Linux 2023 AMI (ap-south-1)
  instance_type = var.instance_type

  tags = {
    Name = "Simple-EC2"
  }

}
