resource "aws_vpc" "asgvpc" {
  cidr_block = "10.0.0.0/16"

}

resource "aws_subnet" "sub1" {
  vpc_id                  = aws_vpc.asgvpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "eu-central-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "sub1"
  }
}

resource "aws_subnet" "sub2" {
  vpc_id                  = aws_vpc.asgvpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "eu-central-1b"
  map_public_ip_on_launch = true
  tags = {
    Name = "sub2"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.asgvpc.id

}

resource "aws_route_table" "rttable" {
  vpc_id = aws_vpc.asgvpc.id
}

resource "aws_route" "rt" {
  route_table_id         = aws_route_table.rttable.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "ass1" {
  subnet_id      = aws_subnet.sub1.id
  route_table_id = aws_route_table.rttable.id

}

resource "aws_route_table_association" "ass2" {
  subnet_id      = aws_subnet.sub2.id
  route_table_id = aws_route_table.rttable.id

}