locals {
  org     = "tf-core"
  project = "gallery"

  namespace = "${local.org}-${local.project}"

  infra = {
    db = {
      password = replace(var.infra_db_password, "/[[:cntrl:]]/", "")
    }
    asg = {
      deploy_version = "1.1.0"
    }
  }
}
