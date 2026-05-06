resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc.cidr_block
  tags = {
    Name = var.vpc.name
  }
}

resource "aws_route_table" "public_route" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "Route-table-pub"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "Route-table-private"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "VPC-Internetgateway"
  }
}

resource "aws_route" "route_gat" {
  destination_cidr_block = "0.0.0.0/0"
  route_table_id         = aws_route_table.public_route.id
  gateway_id             = aws_internet_gateway.igw.id
  depends_on             = [aws_internet_gateway.igw]
}

resource "aws_subnet" "pub_subnets" {
  vpc_id                  = aws_vpc.my_vpc.id
  count                   = length(var.sub_public)
  cidr_block              = var.sub_public[count.index].cidr_block
  availability_zone       = var.sub_public[count.index].availability_zone
  map_public_ip_on_launch = var.sub_public[count.index].map_public_ip_on_launch
  tags = {
    Name = var.sub_public[count.index].name 
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id                  = aws_vpc.my_vpc.id
  count                   = length(var.sub_private)
  cidr_block              = var.sub_private[count.index].cidr_block
  availability_zone       = var.sub_private[count.index].availability_zone
  map_public_ip_on_launch = var.sub_private[count.index].map_public_ip_on_launch
  tags = {
    Name = var.sub_private[count.index].name
  }
}
resource "aws_route_table_association" "public" {
  count          = length(var.sub_public)
  subnet_id      = aws_subnet.pub_subnets[count.index].id
  route_table_id = aws_route_table.public_route.id
}

resource "aws_route_table_association" "private" {
  count          = length(var.sub_private)
  subnet_id      = aws_subnet.private_subnet[count.index].id
  route_table_id = aws_route_table.private.id
}


