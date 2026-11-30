resource "aws_vpc" "jayesh" {
  cidr_block           = var.vpccidr
  enable_dns_hostnames = var.dns_hostnames
  enable_dns_support   = var.dns_support
  tags = {
    Name = "terraform-VPC"
  }
}

resource "aws_subnet" "publicsubnet" {
  count      = length(var.pub_subnet_range)
  vpc_id     = aws_vpc.jayesh.id
  cidr_block = var.pub_subnet_range[count.index]
  tags = {
    Name = "${var.pubsubnetname} ${count.index + 1}"
  }
}

resource "aws_subnet" "privatesubnets" {
  count      = length(var.pvt_subnet_range)
  vpc_id     = aws_vpc.jayesh.id
  cidr_block = var.pvt_subnet_range[count.index]
  tags = {
    Name = "${var.pvtsubnetname} ${count.index + 1}"
  }
}