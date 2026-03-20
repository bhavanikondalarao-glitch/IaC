resource "aws_route_table_association" "a" {
  subnet_id      = var.subnet_id_1
  route_table_id = var.route_table_id
}

resource "aws_route_table_association" "b" {
  gateway_id     = var.subnet_id_2
  route_table_id = var.route_table_id
}

# attach route table to sub-net bro