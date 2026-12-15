locals {
  sso_instance_arn  = one(data.aws_ssoadmin_instances.this.arns)
  identity_store_id = one(data.aws_ssoadmin_instances.this.identity_store_ids)
}

locals {
  group_memberships = merge([
    for user_key, user in var.users : {
      for group_key in user.groups : "${user_key}__${group_key}" => {
        user_key  = user_key
        group_key = group_key
      }
    }
  ]...)
}

locals {
  permission_set_arns = {
    read_only    = aws_ssoadmin_permission_set.read_only.arn
    admin_access = aws_ssoadmin_permission_set.admin_access.arn
  }

  principal_ids = {
    GROUP = {
      for k, g in aws_identitystore_group.this : k => g.group_id
    }
    USER = {
      for k, u in aws_identitystore_user.this : k => u.user_id
    }
  }
}
