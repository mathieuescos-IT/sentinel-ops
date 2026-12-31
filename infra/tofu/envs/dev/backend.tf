terraform {
  backend "s3" {
    key          = "envs/dev/terraform.tfstate"
    region       = "eu-west-3"
    encrypt      = true
    use_lockfile = true
  }
}
