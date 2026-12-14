locals {
  common_tags = {
    Name        = "${var.env_prefix}-resource"
    Environment = var.env_prefix
    ManagedBy   = "Terraform"
  }
}
