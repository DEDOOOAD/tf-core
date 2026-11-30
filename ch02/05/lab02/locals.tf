locals {
  # project config
  org       = "tf-core"
  project   = "lab01"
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
    name                        = "ssm_test"
    ami                         = data.aws_ami.amazon_linux.id
    instance_type               = var.instance_instance_type
    subnet_id                   = data.aws_subnets.default.ids[0]
    associate_public_ip_address = true

    allow_access = {
      port        = var.service_port
      cidr_blocks = var.cidr_blocks
    }
  }
}
