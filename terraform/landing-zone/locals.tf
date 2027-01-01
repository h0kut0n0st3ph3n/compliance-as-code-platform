locals {
  allowed_regions = ["eu-west-3", "eu-central-1"]

  global_service_actions = [
    "iam:*", "organizations:*", "sts:*", "route53:*", "cloudfront:*",
    "support:*", "budgets:*", "ce:*", "waf:*", "wafv2:*", "shield:*",
    "globalaccelerator:*"
  ]
}
