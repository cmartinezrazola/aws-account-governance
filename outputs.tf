output "sso_instance_arn" {
  description = "ARN of the IAM Identity Center instance."
  value       = local.sso_instance_arn
}

output "identity_store_id" {
  description = "Identity Store ID associated with IAM Identity Center."
  value       = local.identity_store_id
}