variable "account_email" {
  description = "Email address for the Organizations account"
  type        = string
  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.account_email))
    error_message = "account_email must be a valid email address."
  }
}

variable "parent_ou_id" {
  description = "Parent Organizational Unit ID or Root ID"
  type        = string
  default     = null
}

variable "iam_user_access_to_billing" {
  description = "IAM user access to billing (ALLOW or DENY)"
  type        = string
  default     = "DENY"
}

variable "cross_account_role_name" {
  description = "IAM role name for cross-account access"
  type        = string
  default     = "OrganizationAccountAccessRole"
}

variable "close_on_deletion" {
  description = "Close account on deletion"
  type        = bool
  default     = false
}

variable "sso_instance_arn" {
  description = "ARN of the SSO instance"
  type        = string
  validation {
    condition     = length(var.sso_instance_arn) > 0
    error_message = "sso_instance_arn must not be empty."
  }
}

variable "session_duration" {
  description = "Session duration in ISO 8601 format (e.g., PT8H)"
  type        = string
  default     = "PT8H"
}

variable "permission_set_description" {
  description = "Description of the permission set"
  type        = string
  default     = null
}

variable "principal_id" {
  description = "ID of the principal (user or group) to assign"
  type        = string
  validation {
    condition     = length(var.principal_id) > 0
    error_message = "principal_id must not be empty."
  }
}

variable "principal_type" {
  description = "Type of principal (USER or GROUP)"
  type        = string
  default     = "GROUP"
  validation {
    condition     = contains(["USER", "GROUP"], var.principal_type)
    error_message = "principal_type must be USER or GROUP."
  }
}
