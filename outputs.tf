output "bucket_name" {
  description = "Name of the R2 bucket"
  value       = cloudflare_r2_bucket.main.name
}

output "custom_domain" {
  description = "Custom domain attached to the bucket (null if not configured)"
  value       = var.custom_domain != null ? cloudflare_r2_custom_domain.main[0].domain : null
}
