output "instance" {
  value = {
    (local.instance.name) = {
      id  = aws_instance.app.id
      eip = aws_instance.app.public_ip

    }
  }
}

output "app_endpoint" {
  value = "http://${aws_instance.app.public_ip}/${local.instance.allow_access.port}"
}