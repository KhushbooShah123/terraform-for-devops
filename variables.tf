variable "ec2_instance_type" {
  # description = "The type of instance to create"
  default = "t3.micro"
  type    = string
}

variable "ec2_ami_id" {
  # description = "The AMI ID to use for the instance"
  default = "ami-01a00762f46d584a1" # ubuntu
  type    = string
}



variable "aws_security_group_name" {
  # description = "The name of the security group to create"
  default = "automate-sg"
  type    = string
}


variable "ec2_default_root_storage_size" {
  # description = "The size of the root storage volume in GB"
  default = 8
  type    = number
}

variable "environment" {
  #description = "The environment for the resources"
  default = "dev"
  type    = string
}