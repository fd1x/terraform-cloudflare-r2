# terraform-cloudflare-r2

Terraform module for Cloudflare R2 bucket with optional custom domain and index rewrite ruleset.

## Overview

```mermaid
graph LR
    A["Module inputs"]:::src --> B["terraform-<br/>cloudflare-r2"]:::ws
    B --> C["R2 bucket"]:::res
    B --> D["Custom domain"]:::res
    B --> E["Ruleset"]:::res

    classDef src fill:#1E3050,stroke:#8A9BB4,stroke-width:1px,color:#E8EEF7
    classDef ws fill:#1D6EF5,stroke:#7BA9FF,stroke-width:1px,color:#E8EEF7
    classDef res fill:#0F1A2E,stroke:#1F3352,stroke-width:1px,color:#C5D1E2
```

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
|------|-------------|------|:--------:|
| account_id | Cloudflare account ID | `string` | yes |
| bucket_name | Name of the R2 bucket | `string` | yes |
| custom_domain | Custom domain to attach to the bucket. Enables the custom domain and index rewrite ruleset when set. | `string` | no |
| location | R2 bucket location hint | `string` | no |
| min_tls | Minimum TLS version the custom domain accepts. Cloudflare defaults an R2 custom domain to 1.0. | `string` | no |
| zone_id | Cloudflare zone ID for the custom domain. Required when custom_domain is set. | `string` | no |

### Outputs

| Name | Description |
|------|-------------|
| bucket_name | Name of the R2 bucket |
| custom_domain | Custom domain attached to the bucket (null if not configured) |
<!-- END_TF_DOCS -->
