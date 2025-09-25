terraform {
  backend "s3" {
    bucket         = "file-deletion-terraform-state"
    key            = "aws/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    use_lockfile   = true
  }
}
