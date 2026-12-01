locals {
  # project config
  org       = "tf-core"
  project   = "lab01"
  namespace = "${local.org}-${local.project}"

  # s3 bucket config
  # s3bucket = {
  #   name   = "tf-this-bucket"
  #   bucket = "${local.namespace}-lhs-this-bucket"

  #   versioning_configuration = {
  #     status = "Enabled"
  #   }
    
  #   public_access_block = {
  #     block_public_acls       = true
  #     block_public_policy     = true
  #     ignore_public_acls      = true
  #     restrict_public_buckets = true
  #   }
  # }

  
}