variable "region" {
  type = string 
  default = "eu-west-3"
}

variable "db" {
  type = string 
}

variable "web" {
  type = string 
}

variable "key" {
  type = string 
  default = "ansible_controller"
}

variable "ec2type" {
  type    = map(object({
    subnet         = string
    security_group = string
  }))
  default = {}
}