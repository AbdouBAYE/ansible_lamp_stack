variable "region" {
  type = string 
  default = "eu-west-3"
}

variable "instance_type" {
    type = string
    default ="t3.small"  
}

variable "key_name" {}

variable "ec2type" {
  type    = map(object({
    subnet         = string
    security_group = string
  }))
  default = {}
}