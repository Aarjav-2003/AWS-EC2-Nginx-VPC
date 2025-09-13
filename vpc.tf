# Creating a VPC
resource "aws_vpc" "rja_vpc" {
    cidr_block="10.0.0.0/16"
    tags={
        Name="rja_vpc"
    }  
}

#Private Subnet
resource "aws_subnet" "private-subnet" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.rja_vpc.id
    tags={
        Name="SUBNET-PRIVATE"
    }
}

#Public Subnet
resource "aws_subnet" "public-subnet" {
    cidr_block = "10.0.2.0/24"
    vpc_id = aws_vpc.rja_vpc.id
    tags={
        Name="SUBNET-PUBLIC"
    }
}

#Internet Gateway
resource "aws_internet_gateway" "my-igw" {
    vpc_id = aws_vpc.rja_vpc.id
    tags={
        Name="your-igw"
    }
}

#Routing Table 
resource "aws_route_table" "my-rt" {
    vpc_id = aws_vpc.rja_vpc.id 
    route {
        cidr_block="0.0.0.0/0"
        gateway_id=aws_internet_gateway.my-igw.id
    }
}

resource "aws_route_table_association" "public-sub" {
    route_table_id = aws_route_table.my-rt.id 
    subnet_id = aws_subnet.public-subnet.id
}