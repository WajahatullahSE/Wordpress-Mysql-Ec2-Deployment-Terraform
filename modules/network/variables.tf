# VPC
variable "vpc_cidr" {
  type = string
}

variable "env_tag" {
  type = string
}

# Subnets
variable "public_subnet_cidr" {
  type = string
}

variable "private_subnet_cidr" {
  type = string
}

variable "az" {
  type = string
}

