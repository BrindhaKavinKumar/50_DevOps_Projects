output "vpc_id" {
  value = aws_vpc.secvpc.id
}

output "public_subnet_id" {
  value = aws_subnet.sub1.id
}

output "private_subnet_id" {
  value = aws_subnet.sub2.id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.gw.id
}

output "nat_gateway_id" {
  value = aws_nat_gateway.ngw.id
}

output "bastion_public_ip" {
  value = aws_instance.secure_instance.public_ip
}

output "bastion_public_dns" {
  value = aws_instance.secure_instance.public_dns
}

output "private_ec2_private_ip" {
  value = aws_instance.secure_instance.private_ip
}