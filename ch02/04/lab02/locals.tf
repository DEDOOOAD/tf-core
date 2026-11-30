locals {
  # project config
  org       = "tf-core"
  project   = "lab03"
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
    type                        = "t3.small"
    associate_public_ip_address = true

    allow_access = {
      port        = 80
      cidr_blocks = ["0.0.0.0/0"]

      protocol = {
        all = -"-1"
        tcp = "tcp"
        ssh = "ssh"
      }
    }
  }


}
