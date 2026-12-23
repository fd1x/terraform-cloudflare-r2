# terraform-cloudflare-r2

> Terraform module for Cloudflare R2 bucket with optional custom domain and index rewrite ruleset.

## Table of Contents

<!-- TOC -->
- [terraform-cloudflare-r2](#terraform-cloudflare-r2)
  - [Table of Contents](#table-of-contents)
  - [Requirements](#requirements)
    - [Development requirements](#development-requirements)
  - [Usage](#usage)
    - [Inputs](#inputs)
    - [Outputs](#outputs)
  - [Notes](#notes)
    - [Index rewrite](#index-rewrite)
    - [Upgrading from 1.x](#upgrading-from-1x)
    - [Overview](#overview)
  - [Author Information](#author-information)
  - [License](#license)
<!-- TOC -->

## Requirements

- [Terraform](https://developer.hashicorp.com/terraform/install), at the version `required_version` in [`terraform.tf`](terraform.tf) allows.
- Cloudflare provider `v5.28.1` or [newer](https://registry.terraform.io/providers/cloudflare/cloudflare/latest), below `v6.0.0`.

### Development requirements

- Task `v3.55.0` or [newer](https://taskfile.dev/docs/installation).
- [Terraform](https://developer.hashicorp.com/terraform/install), at the version in [`terraform.tf`](terraform.tf).
- tflint `v0.66.0` or [newer](https://github.com/terraform-linters/tflint), for `task lint`.
- Go `v1.27.0` or [newer](https://go.dev/dl/), for `task lint`.
- markdownlint-cli `v0.50.1` or [newer](https://github.com/igorshubovych/markdownlint-cli), for `task lint`.
- yamllint `v1.38.0` or [newer](https://github.com/adrienverge/yamllint), for `task lint`.
- Vale `v3.32.0` or [newer](https://vale.sh/docs/install), which the shared profile's `lint-prose` runs from `task lint`.
- terraform-docs `v0.25.1` or [newer](https://terraform-docs.io/user-guide/installation/), for `task terraform-docs`.
- Podman `v6.2.1` or [newer](https://podman.io/docs/installation), for `task checkov`.

## Usage

```hcl
module "r2" {
  source  = "fd1x/r2/cloudflare"
  version = "2.0.0"

  account_id  = var.cloudflare_account_id
  bucket_name = "my-bucket"
  location    = "ENAM"

  # Optional: attach a custom domain, and serve index.html at its root
  custom_domain = "edge.example.com"
  index_rewrite = true
  zone_id       = var.cloudflare_zone_id
}
```

A runnable configuration is in [`examples/basic`](examples/basic).

<!-- BEGIN_TF_DOCS -->
### Inputs

| Name | Description | Type | Required |
|------|-------------|------|:--------:|
| account_id | Cloudflare account ID | `string` | yes |
| bucket_name | Name of the R2 bucket | `string` | yes |
| custom_domain | Custom domain to attach to the bucket. Requires zone_id. | `string` | no |
| index_rewrite | Rewrite `/` on custom_domain to `/index.html`. Creates and owns the zone's http_request_transform entry point ruleset, so leave it off when the zone has URL rewrite rules or another bucket rewrites there. | `bool` | no |
| location | R2 bucket location hint | `string` | no |
| min_tls | Minimum TLS version the custom domain accepts. Cloudflare defaults an R2 custom domain to 1.0. | `string` | no |
| zone_id | Cloudflare zone ID for the custom domain. Required when custom_domain is set. | `string` | no |

### Outputs

| Name | Description |
|------|-------------|
| bucket_name | Name of the R2 bucket |
| custom_domain | Custom domain attached to the bucket (null if not configured) |
<!-- END_TF_DOCS -->

## Notes

### Index rewrite

`index_rewrite = true` rewrites a request for `/` on `custom_domain` to `/index.html`, so the bucket serves a default page. It is off by default because of how Cloudflare stores the rule.

The rule lives in the zone's entry point ruleset for the `http_request_transform` phase, which holds its URL rewrite rules; a zone has exactly one. Header-modification rules and Managed Transforms live in other phases and do not conflict. With the option on, the module creates that ruleset and owns all of it:

- **Creating it fails** if the zone's entry point already exists, even with no rules left in it, for example from a URL rewrite rule made in the dashboard or by other Terraform, or because a second bucket in the same zone also sets `index_rewrite = true`.
- **Once the module owns it,** URL rewrite rules added to the zone elsewhere are removed on the next apply, and turning the option off or destroying the module deletes them with the ruleset.

In those cases leave `index_rewrite` off and add the rule to the ruleset that already exists, with the expression `(http.host eq "edge.example.com" and http.request.uri.path eq "/")` and a static rewrite of the path to `/index.html`.

### Upgrading from 1.x

Version 1.x created the rewrite for every `custom_domain`. To keep it, set `index_rewrite = true` when upgrading; leaving it off makes the next apply destroy the zone's `http_request_transform` ruleset, with every rule in it.

### Overview

```mermaid
graph LR
    A["Module inputs"]:::src --> B["terraform-<br/>cloudflare-r2"]:::ws
    B --> C["R2 bucket"]:::res
    B --> D["Custom domain"]:::res
    B --> E["Index rewrite<br/>ruleset (opt-in)"]:::res

    classDef src fill:#1E3050,stroke:#8A9BB4,stroke-width:1px,color:#E8EEF7
    classDef ws fill:#1D6EF5,stroke:#7BA9FF,stroke-width:1px,color:#E8EEF7
    classDef res fill:#0F1A2E,stroke:#1F3352,stroke-width:1px,color:#C5D1E2
```

## Author Information

This module is maintained by the contributors listed on [GitHub](https://github.com/fd1x/terraform-cloudflare-r2/graphs/contributors).

## License

Licensed under the Apache License, Version 2.0 (the "License").

You may obtain a copy of the License at [apache.org/licenses/LICENSE-2.0](https://www.apache.org/licenses/LICENSE-2.0).

Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on an _"AS IS"_ basis, without WARRANTIES or conditions of any kind, either express or implied.

See the [License](LICENSE) for the specific language governing permissions and limitations under the License.

<!-- fd1x README format v1.6 -->
