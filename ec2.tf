# key pair (login)

resource "aws_key_pair" "my_key" {
  key_name   = "terrs-key-ec2"
  public_key = file("terrs-key-ec2.pub")
}

# VPC & Security Group
resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_group" {
  name        = "automate-sg"
  description = "This will add a TF generated security group "
  vpc_id      = aws_default_vpc.default.id #interpolation to get the default vpc id


  #inbounds rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH from anywhere"

  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP from anywhere"
  }
  # oubounds rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"

  }

  tags = {
    Name = var.aws_security_group_name
  }

}

# ec2 instance

resource "aws_instance" "my_instance" {
  # count = 2 # meta argument to create multiple instances
  for_each = tomap({
    my_instance_1 = "t3.micro"
    #  my_instance_2 = "t3.micro"
  })

  depends_on = [aws_security_group.my_security_group, aws_key_pair.my_key]

  ami = var.ec2_ami_id
  # instance_type   = aws_instance_type  #for count 
  instance_type   = each.value
  key_name        = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_security_group.name]
  user_data       = file("install_nginx.sh")

  root_block_device {
    # volume_size = var.ec2-root_storage_size
    volume_size = var.environment == "prd" ? 10 : var.ec2_default_root_storage_size # conditional operators or terniary operator
    volume_type = "gp3"
  }

  tags = {
    # Name = "my_instance_${count.index + 1}" #for count
    # Nmae = "Mec2instance"
    Name = each.key
    Environment = var.environment
  }
}



# resource "aws_instance" "my_new_instance" {
#   ami = "unknown"
#   instance_type = "t3.micro"
# }