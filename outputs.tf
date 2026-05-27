output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "account_id" {
  description = "ID of the Organizations account"
  value       = module.account.id
}

output "account_arn" {
  description = "ARN of the Organizations account"
  value       = module.account.arn
}

output "permission_set_arn" {
  description = "ARN of the SSO permission set"
  value       = module.permission_set.arn
}

output "assignment_id" {
  description = "ID of the account assignment"
  value       = module.account_assignment.id
}
