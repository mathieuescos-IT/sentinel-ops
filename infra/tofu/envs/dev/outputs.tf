output "target_region" {
  description = "Configured AWS region."
  value       = var.aws_region
}

output "environment" {
  description = "Active deployment environment."
  value       = var.environment
}
