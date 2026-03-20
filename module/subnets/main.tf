resource "aws_subnet" "public_subnet_1" {
  vpc_id     = var.vpc_id
  cidr_block = cidrsubnet(var.vpc_cidr_block,4 ,1)
  tags = {
    Name = "Main"
  }
}

resource "aws_subnet" "public_subnet_2" {
    vpc_id = var.vpc_id
    cidr_block = cidrsubnet(var.vpc_cidr_block, 4, 2)
    tags = {
        Name = "Main"
    }
}