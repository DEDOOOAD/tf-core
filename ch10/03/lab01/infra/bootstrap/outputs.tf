output "instance" {
  value = {
    status = local.s3bucket.versioning_configuration.status
    public_access_block = {
      block_public_acls       = local.s3bucket.public_access_block.block_public_acls
      block_public_policy     = local.s3bucket.public_access_block.block_public_policy
      ignore_public_acls      = local.s3bucket.public_access_block.ignore_public_acls
      restrict_public_buckets = local.s3bucket.public_access_block.restrict_public_buckets
    }
  }
}
