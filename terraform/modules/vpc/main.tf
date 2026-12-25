resource "aws_vpc" "lamp_vpc" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.lamp_vpc.id
  availability_zone       = var.AZ
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "PublicSubnet"
  }
}

resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.lamp_vpc.id
  availability_zone = var.AZ
  cidr_block        = "10.0.2.0/24"

  tags = {
    Name = "PrivateSubnet"
  }
}

resource "aws_eip" "ip_nat" {
  domain = "vpc"
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.lamp_vpc.id

  tags = {
    Name = "internet gateway lamp_vpc"
  }
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.ip_nat.id
  vpc_id        = aws_vpc.lamp_vpc.id
  subnet_id     = aws_subnet.public.id

  tags = {
    Name = "db gw NAT"
  }
  depends_on = [aws_internet_gateway.gw]
}

resource "aws_route_table" "publicroute" {
  vpc_id = aws_vpc.lamp_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
}

resource "aws_route_table" "privateroute" {
  vpc_id = aws_vpc.lamp_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }
}

resource "aws_route_table_association" "routagepub" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.publicroute.id
}

resource "aws_route_table_association" "routagepriv" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.privateroute.id
}



