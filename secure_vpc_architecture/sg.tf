resource "aws_security_group" "bastionsg" {
  vpc_id = aws_vpc.secvpc.id

  tags = {
    Name = "Bastion-SG"
  }

  ingress {
    cidr_blocks = ["94.157.37.54/32"]
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
  }

}

resource "aws_security_group" "ec2sg" {
  vpc_id = aws_vpc.secvpc.id

  tags = {
    Name = "EC2-SG"
  }

  ingress {
    security_groups = [aws_security_group.bastionsg.id]
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"

  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
  }
}