variable "aws_region" {
  description = "Primary AWS region for SentinelOps bootstrap resources."
  type        = string
  default     = "eu-west-3"
}

variable "github_org" {
  description = "GitHub organization or username owning the repository."
  type        = string
}

variable "github_repo" {
  description = "GitHub repository name allowed to assume OIDC roles."
  type        = string
  default     = "sentinel-ops"
}

variable "budget_alert_email" {
  description = "Email address receiving AWS FinOps budget notifications."
  type        = string
  sensitive   = true
}

variable "monthly_budget_limit_usd" {
  description = "Monthly AWS cost budget ceiling in USD."
  type        = string
  default     = "25"
}

variable "owner" {
  description = "Technical owner tag for FinOps attribution."
  type        = string
  default     = "platform-engineering"
}

variable "cost_center" {
  description = "Cost center tag for FinOps reporting."
  type        = string
  default     = "sentinel-ops-r-and-d"
}

variable "github_owner_id" {
  description = "Immutable numeric GitHub owner/organization ID (required for post-July-2026 OIDC sub claims)."
  type        = string
}

variable "github_repo_id" {
  description = "Immutable numeric GitHub repository ID (required for post-July-2026 OIDC sub claims)."
  type        = string
}
