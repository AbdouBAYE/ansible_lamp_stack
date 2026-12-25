output "sg_db" {
    value = aws_security_group.sg_lamp_db.id
}

output "sg_web" {
    value = aws_security_group.sg_lamp_web.id
}