# tf-molecule-iam-sso-permission-set-aws

[![Terraform Format](https://img.shields.io/badge/terraform-fmt-blue?logo=terraform)](https://github.com/PlatformStackPulse/tf-molecule-iam-sso-permission-set-aws/actions)
[![Terraform Validate](https://img.shields.io/badge/terraform-validate-blue?logo=terraform)](https://github.com/PlatformStackPulse/tf-molecule-iam-sso-permission-set-aws/actions)
[![TFLint](https://img.shields.io/badge/tflint-passing-brightgreen?logo=terraform)](https://github.com/PlatformStackPulse/tf-molecule-iam-sso-permission-set-aws/actions)
[![Terraform Test](https://img.shields.io/badge/tests-2%20passed-brightgreen?logo=terraform)](https://github.com/PlatformStackPulse/tf-molecule-iam-sso-permission-set-aws/actions)
[![Security Scan](https://img.shields.io/badge/trivy-passing-brightgreen?logo=aqua)](https://github.com/PlatformStackPulse/tf-molecule-iam-sso-permission-set-aws/actions)
[![Conventional Commits](https://img.shields.io/badge/commits-conventional-blue?logo=conventionalcommits)](https://conventionalcommits.org)
[![Documentation](https://img.shields.io/badge/docs-terraform--docs-blue?logo=readthedocs)](https://github.com/PlatformStackPulse/tf-molecule-iam-sso-permission-set-aws/actions)
[![License](https://img.shields.io/badge/license-MIT-blue?logo=opensourceinitiative)](LICENSE)

Terraform molecule that provisions an AWS Organizations account, creates an SSO permission set, and assigns it to a principal (user or group) in the account. Enables centralized identity and access management via AWS IAM Identity Center.

## Features

- **Organizations account** — provisions a new member account under a parent OU/root, with configurable billing access, cross-account role name, and close-on-deletion behavior.
- **SSO permission set** — creates an IAM Identity Center permission set with a configurable session duration and description.
- **Account assignment** — binds the permission set to a principal (USER or GROUP) on the newly created account, wiring identity → account access in one step.
- **null-label context** — standard `namespace`/`stage`/`name` labeling and tagging via the shared `context.tf`, plus an `enabled` flag to toggle the whole molecule off.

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

## Tests

Unit tests use a mock AWS provider (no credentials, no real resources) and assert on
plan-known values — the null-label id and the `enabled` flag.

```bash
terraform init -backend=false
terraform test -test-directory=tests/unit
```

Integration tests under `tests/integration/` exercise a real `plan`/`apply` and require
AWS credentials:

```bash
terraform test -test-directory=tests/integration
```

Or via the Makefile: `make test-unit` / `make test-integration`.
