# Runs against a mocked provider: no Cloudflare credentials, nothing is created.

mock_provider "cloudflare" {}

variables {
  account_id  = "test-account"
  bucket_name = "example-assets"
}

run "bucket_only" {
  command = plan

  assert {
    condition     = cloudflare_r2_bucket.main.name == "example-assets"
    error_message = "The bucket should take bucket_name."
  }

  assert {
    condition     = length(cloudflare_r2_custom_domain.main) == 0 && length(cloudflare_ruleset.index_rewrite) == 0
    error_message = "Without custom_domain the module should create only the bucket."
  }
}

run "custom_domain_without_rewrite" {
  variables {
    custom_domain = "edge.example.com"
    zone_id       = "00000000000000000000000000000000"
  }

  assert {
    condition     = cloudflare_r2_custom_domain.main[0].min_tls == "1.2"
    error_message = "The custom domain should default to TLS 1.2."
  }

  assert {
    condition     = length(cloudflare_ruleset.index_rewrite) == 0
    error_message = "The index rewrite should be off by default."
  }

  assert {
    condition     = output.custom_domain == "edge.example.com"
    error_message = "custom_domain should report the attached domain."
  }
}

run "custom_domain_with_rewrite" {
  command = plan

  variables {
    custom_domain = "edge.example.com"
    index_rewrite = true
    zone_id       = "00000000000000000000000000000000"
  }

  assert {
    condition     = cloudflare_ruleset.index_rewrite[0].phase == "http_request_transform" && cloudflare_ruleset.index_rewrite[0].zone_id == "00000000000000000000000000000000"
    error_message = "index_rewrite should create the transform ruleset in the custom domain's zone."
  }

  assert {
    condition     = strcontains(cloudflare_ruleset.index_rewrite[0].rules[0].expression, "\"edge.example.com\"")
    error_message = "The rewrite should match only the custom domain."
  }
}

run "custom_domain_requires_zone_id" {
  command = plan

  variables {
    custom_domain = "edge.example.com"
  }

  expect_failures = [
    var.zone_id,
  ]
}

run "index_rewrite_requires_custom_domain" {
  command = plan

  variables {
    index_rewrite = true
  }

  expect_failures = [
    var.index_rewrite,
  ]
}

run "example_basic_plans" {
  command = plan

  module {
    source = "./examples/basic"
  }

  variables {
    account_id = "test-account"
    zone_id    = "00000000000000000000000000000000"
  }
}
