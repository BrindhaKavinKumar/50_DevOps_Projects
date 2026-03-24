resource "aws_instance" "secure_instance" {
  ami                         = var.ami
  instance_type               = var.instance_type
  key_name                    = var.key_name
  subnet_id                   = aws_subnet.sub1.id
  vpc_security_group_ids      = [aws_security_group.bastionsg.id]
  associate_public_ip_address = true

  tags = {
    Name = "bastion-host"
  }
}

resource "aws_instance" "EC2_instance" {
  ami                         = var.ami
  instance_type               = var.instance_type
  key_name                    = var.key_name
  subnet_id                   = aws_subnet.sub2.id
  vpc_security_group_ids      = [aws_security_group.ec2sg.id]
  associate_public_ip_address = false

  tags = {
    Name = "private-ec2"
  }
}