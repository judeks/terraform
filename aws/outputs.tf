output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

# output "subnet_id" {
#   value       = aws_subnet.app.id
#   description = "The ID of the subnet"
# }

output "security_group_id" {
  value = aws_security_group.app.id
}

