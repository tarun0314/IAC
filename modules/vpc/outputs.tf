output "vpcid" {
  description = "This is the ID of the VPC"
  value       = aws_vpc.jayesh.id
}

output "publicsubnet" {
  description = "This is a public subnet"
  value = aws_subnet.publicsubnet[*].id
}

output "pvtsubnet" {
  description = "This is a private subnet"
  value = aws_subnet.privatesubnets[*].id
}