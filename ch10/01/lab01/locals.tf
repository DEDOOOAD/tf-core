locals {
  org     = "tf-core"
  project = "lab01"

  namespace = "${local.org}-${local.project}"

  message = "Hello Github workflow from ${local.namespace}"
}
