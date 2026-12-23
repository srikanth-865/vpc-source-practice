resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = merge(
    var.vpc_tags,
    local.common_tags
  )
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    var.gw_tags,
    local.common_tags
  )
}

resource "aws_subnet" "public" {
  count = length(var.public_subnet_cidr)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr[count.index]
  availability_zone       = local.zone_id[count.index]
  map_public_ip_on_launch = true

  tags = merge(
    var.public_subnet_tags,
    local.common_tags,
       {
    Name =  "${local.Name}-Public- ${split("-",local.zone_id[count.index])[2]}" # for split function we get specific "1a" so output is roboshop-dev-public-1a
    }
    
  )
} 

resource "aws_subnet" "private" {
  count = length(var.private_subnet_cidr)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.private_subnet_cidr[count.index]
  availability_zone       = local.zone_id[count.index]
  map_public_ip_on_launch = false

  tags = merge(
    var.public_subnet_tags,
    local.common_tags,
       {
    Name =  "${local.Name}-Private- ${split("-",local.zone_id[count.index])[2]}" # for split function we get specific "1a" so output is roboshop-dev-public-1a
    }
    
  )
} 


# 1. Create the Route Table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
tags = {
   Name = "${local.Name}-public"
}
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.Name}-private"
}
}

