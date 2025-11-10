variable "vpc_id" {
  type = string
}

variable "env_tag" {
  type = string
}

variable "my_ip" {
  type        = string
  #default     = "0.0.0.0/0"
  #description = "you can put your personal ip or tr will use default 0.0.0.0"
}
