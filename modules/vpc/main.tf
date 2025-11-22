# Create a VPC

resource "aws_vpc" "VPC" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "MyTerraformVPC"
  }
}

# Create public subnet

resource "aws_subnet" "publicSubnet" {
  vpc_id     = aws_vpc.VPC.id
  cidr_block = "10.0.1.0/24"
}

# Create private subnet

resource "aws_subnet" "privateSubnet" {
  vpc_id     = aws_vpc.VPC.id
  cidr_block = "10.0.2.0/24"
}

# Create an internet gateway

resource "aws_internet_gateway" "internetGateway" {
  vpc_id = aws_vpc.VPC.id

  tags = {
    Name = "internetGateway"
  }
}

# Create a route table for public IP subnet

resource "aws_route_table" "publicRouteTable" {
  vpc_id = aws_vpc.VPC.id

  route {
    cidr_block = "0.0.0.0/0" #means every internet should be connected to the internet gateway
    gateway_id = aws_internet_gateway.internetGateway.id
  }

  tags = {
    Name = "publicRouteTable"
  }
}

# map the public route table to the public subnet so subnet can have inbound and outbound traffic with internet gateway

resource "aws_route_table_association" "mapPublicRouteToPublicSubnet" {
  subnet_id      = aws_subnet.publicSubnet.id
  route_table_id = aws_route_table.publicRouteTable.id
}



output "vpc_id" {
  value = aws_vpc.VPC.id
}


output "subnetid" {
  value = aws_subnet.publicSubnet.id
}
