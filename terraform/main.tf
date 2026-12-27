module "vpc" {
  source = "./modules/vpc"
}

module "sg" {
  source = "./modules/security_group"
  vpc_id = module.vpc.vpc_id
}

module "ec2_lamp" {
  source = "./modules/ec2"
  ec2type = {
    lamp-web = {
      subnet         = module.vpc.subnet_public
      security_group = module.sg.sg_web
    }
    lamp-db = {
      subnet         = module.vpc.subnet_private
      security_group = module.sg.sg_db
    }
  }
  key_name   = var.key
  depends_on = [aws_key_pair.controller]
}

resource "aws_key_pair" "controller" {
  key_name   = var.key
  public_key = file("/home/vagrant/.ssh/ansiblecontroller.pub")
}
