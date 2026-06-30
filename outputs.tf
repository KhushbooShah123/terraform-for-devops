# Outputs for each instance created using count

# output "ec2_public_ip" {
#   # "The public IP address of the EC2 instance"
#   value = aws_instance.my_instance[*].public_ip
# }

# output "ec2_public_dns" {
#   #"The public DNS name of the EC2 instance"
#   value = aws_instance.my_instance[*].public_dns
# }

# output "ec2_private_ip" {
#   #"The private IP address of the EC2 instance"
#   value = aws_instance.my_instance[*].private_ip
# }



# outputs for each instance created using for_each
output "ec2_public_ip" {
  #"The public IP address of the EC2 instance"
  value = [
    for instance in aws_instance.my_instance : instance.public_ip
  ]
}

output "ec2_public_dns" {
  #"The public DNS name of the EC2 instance"
  value = [
    for instance in aws_instance.my_instance : instance.public_dns
  ]
}

output "ec2_private_ip" {
  #"The private IP address of the EC2 instance"
  value = [
    for instance in aws_instance.my_instance : instance.private_ip
  ]
}