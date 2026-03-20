variable "security_group_id" {
  
  type = string
}

variable "public_subnet_id1" {
    type = string
}

variable "public_subnet_id2" {
    type = string
}
#aws_lb_target_group.my_learning_target_group.arn
variable "taget_group_arn" {
    type = string
}