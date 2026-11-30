output "instance" {
  value = {
    (local.instance.name) = {
      id  = aws_instance.ssm_test.id
      eip = aws_instance.ssm_test.public_ip

    }
    # web = {
    #   id = aws_instance.web_test.id
    #   eip = aws_instance.web_test.public_ip
    # }
  }
}

output "sg" {
  value = {
    id   = aws_security_group.instance.id
    name = aws_security_group.instance.name
  }
}