variable "vpc" {
  type = object({
    name       = string
    cidr_block = string
  })
}

variable "sub_public" {
  type = list(object({
    name                    = string
    cidr_block              = string
    availability_zone       = string
    map_public_ip_on_launch = bool
  }))
}

variable "sub_private" {
  type = list(object({
    name                    = string
    cidr_block              = string
    availability_zone       = string
    map_public_ip_on_launch = bool
  }))
}
variable "sg_tf" {
  type = object({
    name = string
    ingress_rules = list(object({
      name        = string
      from_port   = number
      to_port     = number
      cidr_ipv4   = string
      ip_protocol = string
    }))
  })
}

variable "aws_key" {
  type = object({
    key_name   = string
    public_key = optional(string, "~/.ssh/id_ed25519.pub")
  })
}
variable "web_server" {
  type = object({
    username = string
  })
  default = {
    username = "ubuntu"
  }
}