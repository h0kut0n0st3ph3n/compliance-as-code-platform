resource "aws_organizations_account" "test" {
  name      = "compliance-test"
  email     = var.test_account_email
  parent_id = aws_organizations_organizational_unit.compliance.id
  role_name = "OrganizationAccountAccessRole"
}
