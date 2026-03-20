output "security_id" {
    value = aws_security_group.lb_sg.id
}

output "loadbalancer_secuirty_id" {
    value = aws_security_group.sg_attach.id
}