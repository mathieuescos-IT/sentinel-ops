provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      project     = "sentinel-ops"
      environment = var.environment
      managed_by  = "opentofu"
      owner       = var.owner
      cost_center = var.cost_center
    }
  }
}
