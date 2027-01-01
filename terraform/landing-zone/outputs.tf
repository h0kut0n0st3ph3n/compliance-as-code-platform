output "compliance_ou_id" {
  value = aws_organizations_organizational_unit.compliance.id
}

output "test_account_id" {
  value = aws_organizations_account.test.id
}
