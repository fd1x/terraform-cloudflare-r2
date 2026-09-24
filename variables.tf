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
  description = "Custom domain to attach to the bucket. Enables the custom domain and index rewrite ruleset when set."
  type        = string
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
}
