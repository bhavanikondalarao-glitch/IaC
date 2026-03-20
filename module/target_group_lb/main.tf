resource "aws_lb_target_group" "my_learning_target_group" {
  name     = "tf-lb-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
  target_type = "instance"
}

resource "aws_lb_target_group_attachment" "attch_ec2_one" {
  target_group_arn = aws_lb_target_group.my_learning_target_group.arn
  target_id        = var.instance_1
  port             = 80
}


resource "aws_lb_target_group_attachment" "attch_ec2_two" {
  target_group_arn = aws_lb_target_group.my_learning_target_group.arn
  target_id        = var.instance_2
  port             = 80
}