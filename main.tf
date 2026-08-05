terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

locals {
  requires_policy = length(var.trusted_decryption_account_ids) > 0 || length(var.trusted_encryption_account_ids) > 0
}

data "aws_caller_identity" "current" {}

resource "aws_kms_key" "key" {
  description = var.description

  tags = var.tags
}

resource "aws_kms_alias" "key" {
  name          = var.alias
  target_key_id = aws_kms_key.key.key_id
}

resource "aws_kms_key_policy" "key" {
  count = local.requires_policy ? 1 : 0

  key_id = aws_kms_key.key.key_id
  policy = templatefile("${path.module}/key-policy.tftpl", {
    this_account        = data.aws_caller_identity.current.account_id
    decryption_accounts = var.trusted_decryption_account_ids
    encryption_accounts = var.trusted_encryption_account_ids
  })
}
