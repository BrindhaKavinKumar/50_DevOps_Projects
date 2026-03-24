resource "aws_vpc" "multienv_vpc" {
    cidr_block = var.vpc_cidr

    tags = merge(
        var.common_tags,
        {
            Name = "${var.environment}-vpc"
        }
    )
  
}

resource "aws_subnet" "multienv_subnet" {
    vpc_id = aws_vpc.multienv_vpc.id
    cidr_block = var.public_subnet_cidr
    availability_zone = var.availability_zone
    map_public_ip_on_launch = true

    tags = merge(
        var.common_tags,
        {
            Name = "${var.environment}-public-subnet"
        }
    )
  
}

resource "aws_internet_gateway" "multienv_ig" {
    vpc_id = aws_vpc.multienv_vpc.id
    tags = merge(
        var.common_tags,
        {
            Name = "${var.environment}-igw"
        }
    )
  
}

resource "aws_route_table" "multienv_rt" {
    vpc_id = aws_vpc.multienv_vpc.id

    tags = merge(
        var.common_tags,
        {
            Name = "${var.environment}-rt"
        }
    )
  
}

resource "aws_route" "multienv_route" {
    route_table_id = aws_route_table.multienv_rt.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.multienv_ig.id
  
}

resource "aws_route_table_association" "multienv_rta" {
    subnet_id = aws_subnet.multienv_subnet.id
    route_table_id = aws_route_table.multienv_rt.id
  
}