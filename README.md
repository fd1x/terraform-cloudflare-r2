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
### Inputs

| Name | Description | Type | Required |
| ---- | ----------- | ---- | :------: |
| account_id | Cloudflare account ID | `string` | yes |
| bucket_name | Name of the R2 bucket | `string` | yes |
| custom_domain | Custom domain to attach to the bucket. Enables the custom domain and index rewrite ruleset when set. | `string` | no |
| location | R2 bucket location hint | `string` | no |
| zone_id | Cloudflare zone ID for the custom domain. Required when custom_domain is set. | `string` | no |

### Outputs

| Name | Description |
| ---- | ----------- |
| bucket_name | Name of the R2 bucket |
| custom_domain | Custom domain attached to the bucket (null if not configured) |
<!-- END_TF_DOCS -->
