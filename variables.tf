variable "aws_region" {
  description = "AWS region where IAM Identity Center and governance resources are managed"
  type        = string
  default     = "eu-central-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-\\d+$", var.aws_region))
    error_message = "aws_region must be a valid AWS region identifier (e.g., eu-central-1, us-east-1)."
  }
}

variable "users" {
  description = "Users to provision in the IAM Identity Center Identity Store."
  type = map(object({
    user_name    = string
    display_name = string
    given_name   = string
    family_name  = string
    email        = string
    groups       = list(string)
  }))
}

variable "groups" {
  description = "Groups to provision in the IAM Identity Center Identity Store."
  type = map(object({
    display_name = string
    description  = string
  }))
}

variable "account_assignments" {
  description = "IAM Identity Center account assignments mapping groups or users to permission sets and target AWS accounts."
  type = map(object({
    principal_type = string
    principal_key  = string
    permission_set = string
    target_id      = string
  }))
  default = {}
}
