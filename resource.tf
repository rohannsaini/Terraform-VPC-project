


# # Optional: Bastion Host in Public Subnet (for accessing private instance via SSH)
# resource "aws_instance" "bastion" {
#   ami                    = "ami-0c02fb55956c7d316"  # Ubuntu 24.04 LTS
#   instance_type          = "t2.micro"
#   subnet_id              = aws_subnet.public_1.id
#   vpc_security_group_ids = [aws_security_group.public_bastion.id]
#   key_name               = aws_key_pair.hello.key_name

#   tags = {
#     Name = "bastion-host"
#   }
# }

# # Outputs
# output "vpc_id" {
#   value       = aws_vpc.main.id
#   description = "VPC ID"
# }

# output "nat_gateway_ip" {
#   value       = aws_eip.nat.public_ip
#   description = "NAT Gateway Public IP"
# }

# output "private_instance_ip" {
#   value       = aws_instance.private_instance.private_ip
#   description = "Private Instance Private IP"
# }

# output "bastion_public_ip" {
#   value       = aws_instance.bastion.public_ip
#   description = "Bastion Host Public IP"
# }

# output "ssh_to_bastion" {
#   value       = "ssh -i C:\\Users\\LENOVO\\OneDrive\\Desktop\\terraform\\~\\Desktop\\hello.pem ubuntu@${aws_instance.bastion.public_ip}"
#   description = "Command to SSH into bastion"
# }

# output "ssh_to_private_from_bastion" {
#   value       = "ssh -i C:\\Users\\LENOVO\\OneDrive\\Desktop\\terraform\\~\\Desktop\\hello.pem ubuntu@${aws_instance.private_instance.private_ip}"
#   description = "Command to SSH into private instance from bastion"
# }
