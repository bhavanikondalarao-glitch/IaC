output "vpc_id" {
    value = aws_vpc.nany_vpc.id
    sensitive = false
}

output "vpc_cidr_block" {
    value = aws_vpc.nany_vpc.cidr_block
}