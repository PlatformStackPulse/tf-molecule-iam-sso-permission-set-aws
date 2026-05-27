# tf-molecule-iam-sso-permission-set-aws

Terraform molecule that provisions an AWS Organizations account, creates an SSO permission set, and assigns it to a principal (user or group) in the account. Enables centralized identity and access management via AWS IAM Identity Center.

## Usage

```hcl
module "dev_account_access" {
  source = "git::https://github.com/PlatformStackPulse/tf-molecule-iam-sso-permission-set-aws.git?ref=v1.0.0"

  namespace   = "psp"
  environment = "dev"
  name        = "developers"

  account_email    = "dev-account@company.com"
  parent_ou_id     = "ou-abcd-12345678"
  sso_instance_arn = "arn:aws:sso:::instance/ssoins-1234567890abcdef"
  principal_id     = "9067543210-abcdef01-2345-6789-abcd-ef0123456789"
  principal_type   = "GROUP"
  session_duration = "PT8H"

  permission_set_description = "Developer access to dev account"
}
```

<!-- BEGIN_TF_DOCS -->
<!-- END_TF_DOCS -->
