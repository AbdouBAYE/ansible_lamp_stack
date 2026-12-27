data "aws_ami" "almaLinux10-ami" {
  most_recent = true
  region = var.region
  owners = [764336703387]
  filter {
    name   = "name"
    values = ["AlmaLinux*"]
  }
}

resource "aws_instance" "lamp_host" {
  ami           = data.aws_ami.almaLinux10-ami.id
  instance_type = var.instance_type
  subnet_id     = each.value.subnet
  key_name = var.key_name
  vpc_security_group_ids = [each.value.security_group]
  tags = {
    Name = each.key
  }
  for_each = var.ec2type
}
