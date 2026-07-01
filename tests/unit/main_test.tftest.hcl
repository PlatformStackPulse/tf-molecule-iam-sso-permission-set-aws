# Unit Tests — tf-molecule-iam-sso-permission-set-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Assertions target plan-KNOWN values only (the null-label id string, the
# `enabled` flag, and input pass-throughs). Computed ARNs/IDs from the child
# atoms are unknown under a mock provider, so they are intentionally NOT
# asserted on.
#
# Run:         terraform test -test-directory=tests/unit
# Verbose:     terraform test -test-directory=tests/unit -verbose
# Single test: terraform test -test-directory=tests/unit -run "creates_when_enabled"

mock_provider "aws" {}

variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  account_email    = "dev-account@example.com"
  parent_ou_id     = "ou-abcd-12345678"
  sso_instance_arn = "arn:aws:sso:::instance/ssoins-1234567890abcdef"
  principal_id     = "9067543210-abcdef01-2345-6789-abcd-ef0123456789"
  principal_type   = "GROUP"
  session_duration = "PT8H"

  permission_set_description = "Developer access to the dev account"
}

# ---------------------------------------------------------------------------
# Test: module composes its atoms when enabled (default)
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = module.this.id == "eg-test-thing"
    error_message = "null-label id should be 'eg-test-thing' for namespace=eg stage=test name=thing"
  }

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true when the module is enabled"
  }

  assert {
    condition     = module.this.enabled == true
    error_message = "context should report enabled=true by default"
  }
}

# ---------------------------------------------------------------------------
# Test: label context flows through to a differently-labeled instance
# ---------------------------------------------------------------------------
run "label_id_reflects_context" {
  command = plan

  variables {
    namespace = "acme"
    stage     = "prod"
    name      = "admins"
  }

  assert {
    condition     = module.this.id == "acme-prod-admins"
    error_message = "null-label id should reflect namespace/stage/name inputs"
  }

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true by default"
  }
}
