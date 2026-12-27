variable "region" {
  type = string
}

variable "key" {
  type = string
}

variable "ec2type" {
  type = map(object({
    subnet         = string
    security_group = string
  }))
  default = {}
}