variable "instance_instance_type" {
  type    = string
  default = "t3.micro"

  validation {
    condition     = contains(["t3.small", "t3.micro"], var.instance_instance_type)
    error_message = "엌ㅋㅋㅋ"
  }
}


variable "service_port" {
  type    = string
  default = 80

  validation {
    condition     = 0 < var.service_port && var.service_port < 65535
    error_message = "포트 에러"
  }
}

variable "cidr_blocks" {
  type    = list(string)
  default = ["127.0.0.0/16"]

  validation {
    condition     = length(var.cidr_blocks) > 0
    error_message = "사이더 블럭 범위 초과"
  }
}
