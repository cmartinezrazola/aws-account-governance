# aws-account-governance

Terraform configuration for AWS account governance, including AWS Organizations, IAM Identity Center identities, permission sets, account assignments, and additional governance resources backed by remote S3 state.

## Repository Structure

- `locals.tf`: Shared local values, lookups, flattened structures, and ID/ARN mappings.
- `variables.tf`: Input variable declarations for accounts, organization settings, identities, and access assignments.
- `users.tf` (and/or `groups.tf`): Identity Store users, groups, and group memberships.
- `permission_sets.tf`: IAM Identity Center permission sets and policy attachments.
- `assignments.tf`: Account assignments mapping principals to permission sets and target AWS accounts.
- `terraform.tfvars.example`: Sanitized example variable file with placeholder values.
- `terraform.tfvars`: Local untracked variable file with real account IDs and personal data (ignored via `.gitignore`).


## Local Setup

1. Ensure the remote S3 state backend from the bootstrap repository is provisioned and initialized.
2. Copy the template file and populate your local values:

   ```bash
   cp terraform.tfvars.example terraform.tfvars