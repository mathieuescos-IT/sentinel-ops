variable "aws_region" {
  description = "Primary AWS region for Sentinel Ops resources."
  type        = string
  default     = "eu-west-3"
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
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
