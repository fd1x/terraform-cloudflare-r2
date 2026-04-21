# terraform-cloudflare-r2

Terraform module for Cloudflare R2 bucket with optional custom domain and index rewrite ruleset.

## Usage

```hcl
module "r2" {
  source  = "app.terraform.io/gridwatch/r2/cloudflare"
  version = "1.0.0"

  account_id  = var.cloudflare_account_id
  bucket_name = "my-bucket"
  location    = "ENAM"

  # Optional: attach a custom domain with automatic index rewrite
  custom_domain = "edge.example.com"
  zone_id       = var.cloudflare_zone_id
}
```

<!-- BEGIN_TF_DOCS -->
<!-- END_TF_DOCS -->
