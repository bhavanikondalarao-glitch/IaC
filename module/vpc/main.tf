resource "aws_vpc" "nany_vpc" {
  cidr_block       = var.babby_cidr_block_name
  instance_tenancy = "default"
  tags = {
    Name = "main"
  }
}