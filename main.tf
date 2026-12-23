# see https://registry.terraform.io/providers/cloudflare/cloudflare/5.28.1/docs/resources/r2_bucket
resource "cloudflare_r2_bucket" "main" {
  account_id = var.account_id
  location   = var.location
  name       = var.bucket_name
}

# see https://registry.terraform.io/providers/cloudflare/cloudflare/5.28.1/docs/resources/r2_custom_domain
resource "cloudflare_r2_custom_domain" "main" {
  count = var.custom_domain != null ? 1 : 0

  account_id  = var.account_id
  bucket_name = cloudflare_r2_bucket.main.name
  domain      = var.custom_domain
  enabled     = true
  min_tls     = var.min_tls
  zone_id     = var.zone_id
}

# Rewrite bare "/" to "/index.html" so the bucket serves a default page. This is the
# zone's entry point ruleset for the phase, of which a zone has one: see the README.
# see https://registry.terraform.io/providers/cloudflare/cloudflare/5.28.1/docs/resources/ruleset
resource "cloudflare_ruleset" "index_rewrite" {
  count = var.custom_domain != null && var.index_rewrite ? 1 : 0

  kind    = "zone"
  name    = "R2 index rewrite (${var.bucket_name})"
  phase   = "http_request_transform"
  zone_id = var.zone_id

  rules = [
    {
      action      = "rewrite"
      description = "Serve index.html at root"
      enabled     = true
      expression  = "(http.host eq \"${var.custom_domain}\" and http.request.uri.path eq \"/\")"

      action_parameters = {
        uri = {
          path = {
            value = "/index.html"
          }
        }
      }
    }
  ]
}
