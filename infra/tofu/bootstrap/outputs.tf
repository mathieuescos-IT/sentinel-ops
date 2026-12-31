output "tfstate_bucket_name" {
  description = "S3 bucket storing OpenTofu remote state and native .tflock files."
  value       = aws_s3_bucket.tfstate.bucket
}

output "github_oidc_provider_arn" {
  description = "ARN of the GitHub Actions OIDC identity provider."
  value       = aws_iam_openid_connect_provider.github.arn
}

output "gha_plan_role_arn" {
  description = "IAM role ARN assumed by GitHub Actions on Pull Requests (read-only + lockfile)."
  value       = aws_iam_role.gha_plan.arn
}

output "gha_deploy_dev_role_arn" {
  description = "IAM role ARN assumed by GitHub Actions on main branch deployments."
  value       = aws_iam_role.gha_deploy_dev.arn
}

output "monthly_budget_name" {
  description = "Name of the monthly FinOps AWS Budget."
  value       = aws_budgets_budget.monthly_account.name
}
