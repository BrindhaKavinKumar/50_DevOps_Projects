output "vpc_id" {
    value = aws_vpc.multienv_vpc.id
  
}

output "public_subnet_id" {
    value = aws_subnet.multienv_subnet.id
  
}