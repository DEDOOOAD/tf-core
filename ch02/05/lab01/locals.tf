locals {
  # project config
  org       = "tf-core"
  project   = "lab01"
  namespace = "${local.org}-${local.project}"

  # iam
  iamrole = {
    name = "instance"

    assume_role_policy = jsonencode({
      Version : "2012-10-17"
      Statement : [{
        Effect : "Allow"
        Action : "sts:AssumeRole"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }]
    })

    # using arn
    policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }

  # instance
  instance = {
    name                        = "ssm_test"
    ami                         = "ami-0ada8527e6dc686a3"
    instance_type               = var.instance_instance_type
    associate_public_ip_address = true

    allow_access = {
      port        = var.service_port
      cidr_blocks = var.cidr_blocks
    }
  }
}
