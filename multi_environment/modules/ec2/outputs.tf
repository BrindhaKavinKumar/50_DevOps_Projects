output "instance_id" {
    value = aws_instance.multenv_instance.id
}

output "public_ip" {
    value = aws_instance.multenv_instance.public_ip
  
}