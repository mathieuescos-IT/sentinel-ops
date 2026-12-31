provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      project     = "sentinel-ops"
      environment = "bootstrap"
      managed_by  = "opentofu"
      owner       = var.owner
      cost_center = var.cost_center
    }
  }
}
