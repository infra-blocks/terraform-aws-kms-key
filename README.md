# aws-kms-symmetric-key

Provides an AWS KMS symmetric key with the default settings. We also require
users to provide an alias for the key.

When trusted accounts are provided, the default AWS key policy is
overridden. The default policy lists the owning account as the sole operator
of the key. When overridden, this module always add the owning account
as an operator within the policy.
