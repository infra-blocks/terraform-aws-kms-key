variable "alias" {
  type        = string
  description = "The key's alias, in the form of 'alias/the-alias'."
}

variable "description" {
  type        = string
  description = "The KMS key's description."
}

variable "tags" {
  type        = map(string)
  description = "The set of tags to apply to resources provided by this module."
  default     = {}
}

variable "trusted_decryption_account_ids" {
  type        = set(string)
  description = <<EOT
The set of AWS account IDs that have decryption privileges on the KMS key. Note that the owner
account is always implied, so it doesn't need to be included here. Leaving this field and
`trusted_encryption_account_ids` empty will result in no policy being created (default AWS policy is used).
EOT
  default     = []
}

variable "trusted_encryption_account_ids" {
  type        = set(string)
  description = <<EOT
The set of AWS account IDs that have encryption privileges on the KMS key. Note that the owner
account is always implied, so it doesn't need to be included here. Leaving this field and
`trusted_decryption_account_ids` empty will result in no policy being created (default AWS policy is used).
EOT
  default     = []
}
