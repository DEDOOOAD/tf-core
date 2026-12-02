locals {
  # project config
  org       = "tf-core"
  project   = "gallery"
  namespace = "${local.org}-${local.project}"

  # network
  network = {
    vpc_id = data.aws_vpc.default.id
  }

  # iam
  iamrole = {
    name = "instance"

    assume_role_policy = data.aws_iam_policy_document.ec2_assume_role_policy.json

    # using arn
    policy_arn = data.aws_iam_policy.ssm_instance_core.arn
  }

  # instance
  instance = {
    name                        = "app"
    ami                         = data.aws_ami.amazon_linux.id
    instance_type               = var.instance_instance_type
    subnet_id                   = data.aws_subnets.default.ids[0]
    associate_public_ip_address = true

    user_data_base64 = base64encode(templatefile("templates/user_data.sh.tpl", {
      profile     = "dev"
      server_port = var.service_port
    }))

    allow_access = {
      port        = var.service_port
      cidr_blocks = var.cidr_blocks
    }
  }
}
