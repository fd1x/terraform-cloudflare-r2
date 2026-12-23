variable "account_id" {
  description = "Cloudflare account ID"
  type        = string
}

variable "bucket_name" {
  description = "Name of the R2 bucket"
  type        = string
}

variable "custom_domain" {
  default     = null
  description = "Custom domain to attach to the bucket. Requires zone_id."
  type        = string
}

variable "index_rewrite" {
  default     = false
  description = "Rewrite `/` on custom_domain to `/index.html`. Creates and owns the zone's http_request_transform entry point ruleset, so leave it off when the zone has URL rewrite rules or another bucket rewrites there."
  nullable    = false
  type        = bool

  validation {
    condition     = !var.index_rewrite || var.custom_domain != null
    error_message = "index_rewrite requires custom_domain."
  }
}

variable "location" {
  default     = "ENAM"
  description = "R2 bucket location hint"
  type        = string
}

variable "min_tls" {
  default     = "1.2"
  description = "Minimum TLS version the custom domain accepts. Cloudflare defaults an R2 custom domain to 1.0."
  type        = string

  validation {
    condition     = contains(["1.2", "1.3"], var.min_tls)
    error_message = "min_tls must be 1.2 or 1.3."
  }
}

variable "zone_id" {
  default     = null
  description = "Cloudflare zone ID for the custom domain. Required when custom_domain is set."
  type        = string

  validation {
    condition     = var.custom_domain == null || try(length(var.zone_id) > 0, false)
    error_message = "zone_id is required when custom_domain is set."
  }
}
