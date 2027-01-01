resource "aws_organizations_organizational_unit" "compliance" {
  name      = "compliance"
  parent_id = aws_organizations_organization.this.roots[0].id
}

resource "aws_organizations_policy" "deny_non_eu" {
  name        = "deny-non-eu-regions"
  description = "Region restriction for the compliance OU"
  type        = "SERVICE_CONTROL_POLICY"

  content = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "DenyOutsideEURegions"
      Effect    = "Deny"
      NotAction = local.global_service_actions
      Resource  = "*"
      Condition = {
        StringNotEquals = {
          "aws:RequestedRegion" = local.allowed_regions
        }
      }
    }]
  })
}

resource "aws_organizations_policy_attachment" "compliance" {
  policy_id = aws_organizations_policy.deny_non_eu.id
  target_id = aws_organizations_organizational_unit.compliance.id
}
