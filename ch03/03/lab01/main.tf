resource "aws_security_group" "this" {
  name = "${local.namespace}-sg-this"

  egress {
    from_port   = 10
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    # prevent_destroy = true
  }

  tags = {
    Name = "${local.namespace}-sg-this"
  }
}

resource "aws_security_group" "that" {
  name = "${local.namespace}-sg-that"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes        = [tags["Name"]]
    create_before_destroy = true
    replace_triggered_by  = [aws_security_group.this]
  }

  tags = {
    Name = "${local.namespace}-sg-that"
  }
}