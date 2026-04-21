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

variable "zone_id" {
  default     = null
  description = "Cloudflare zone ID for the custom domain. Required when custom_domain is set."
  type        = string
}
