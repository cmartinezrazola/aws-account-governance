resource "aws_ssoadmin_account_assignment" "this" {
  for_each = var.account_assignments

  instance_arn       = local.sso_instance_arn
  permission_set_arn = local.permission_set_arns[each.value.permission_set]
  principal_id       = local.principal_ids[each.value.principal_type][each.value.principal_key]
  principal_type     = each.value.principal_type
  target_id          = each.value.target_id
  target_type        = "AWS_ACCOUNT"
}
