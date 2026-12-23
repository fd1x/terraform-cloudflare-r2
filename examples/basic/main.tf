# Creates an R2 bucket and serves it at edge.example.com.
# The Cloudflare provider reads its API token from CLOUDFLARE_API_TOKEN.

terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = ">= 5.28.1, < 6.0.0"
    }
  }

  required_version = ">= 1.16.0, < 2.0.0"
}

provider "cloudflare" {}

variable "account_id" {
  description = "Cloudflare account ID"
  type        = string
}

variable "zone_id" {
  description = "Cloudflare zone ID of example.com"
  type        = string
}

module "r2" {
  source = "../.."

  account_id    = var.account_id
  bucket_name   = "example-assets"
  custom_domain = "edge.example.com"
  zone_id       = var.zone_id
}

output "custom_domain" {
  description = "Custom domain attached to the bucket"
  value       = module.r2.custom_domain
}
