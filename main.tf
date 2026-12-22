terraform { required_providers { aws = { source = "hashicorp/aws", version = "~> 5.0" } } }
provider "aws" { region = var.region }
variable "region" { default = "eu-west-2" }
variable "bucket_name" { type = string }
resource "aws_s3_bucket" "site" { bucket = var.bucket_name }
resource "aws_s3_bucket_versioning" "site" { bucket = aws_s3_bucket.site.id
 versioning_configuration { status = "Enabled" } }
resource "aws_s3_bucket_public_access_block" "site" { bucket = aws_s3_bucket.site.id
 block_public_acls = true
 block_public_policy = true
 ignore_public_acls = true
 restrict_public_buckets = true }
output "bucket" { value = aws_s3_bucket.site.bucket }
