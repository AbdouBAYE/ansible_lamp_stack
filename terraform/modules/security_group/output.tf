output "sg-db" {
    value = aws_security_group.sg_lamp_db.id
}

output "sg-web" {
    value = aws_security_group.sg_lamp_web.id
}