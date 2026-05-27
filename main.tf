# -----------------------------------------------------
# Molecule: IAM SSO Permission Set
# Creates an Organizations account, SSO permission set,
# and account assignment for centralized access management.
# -----------------------------------------------------

module "account" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-organizations-account-aws.git?ref=24123d6df4849106b2fc9afa9206a8f92aeeb6d1"

  context                    = module.this.context
  email                      = var.account_email
  parent_id                  = var.parent_ou_id
  iam_user_access_to_billing = var.iam_user_access_to_billing
  role_name                  = var.cross_account_role_name
  close_on_deletion          = var.close_on_deletion
}

module "permission_set" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-ssoadmin-permission-set-aws.git?ref=4c07b6f61ac8de8ecd2c6c3223d11082f1e4fc0a"

  context          = module.this.context
  instance_arn     = var.sso_instance_arn
  session_duration = var.session_duration
  description      = var.permission_set_description
}

module "account_assignment" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-ssoadmin-account-assignment-aws.git?ref=2f7ecdc6cc3a91a0ea563147377b013213b5e906"

  context            = module.this.context
  instance_arn       = var.sso_instance_arn
  permission_set_arn = module.permission_set.arn
  principal_id       = var.principal_id
  principal_type     = var.principal_type
  target_account_id  = module.account.id

  depends_on = [module.permission_set, module.account]
}
