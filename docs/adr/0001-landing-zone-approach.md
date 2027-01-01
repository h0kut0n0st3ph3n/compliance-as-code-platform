# ADR 0001: Landing zone built on AWS Organizations with Terraform

- Status: Proposed (draft, 30 Dec 2026)
- Deciders: project owner
- Scope: layer 1 (landing zone) of `compliance-as-code-platform`

## Context

The project needs a multi-account AWS landing zone with:

- Service control policies (SCPs) and organizational units (OUs).
- Centralized logging (organization CloudTrail, Config) and security services (GuardDuty, Security Hub) with delegated administrators.
- KMS keys for state, logs and data.
- Everything defined as code, tested in CI (`terraform test`, Conftest, Access Analyzer validation) and destroyed at the end of each billable session.

The project is public, so the setup must be reproducible from the repository alone.

## Decision

Build the landing zone directly on AWS Organizations, managed with Terraform, without AWS Control Tower. Use the AWS provider for each component (organization, OUs, SCPs, delegated administrators, org trail, KMS, GuardDuty, Security Hub, Config aggregation).

## Alternatives considered

| Option | What it is | Why not chosen |
|---|---|---|
| **A. Control Tower with Account Factory for Terraform (AFT)** | AWS managed landing zone, with account vending and customizations driven by Terraform. | Guardrails and baseline setup are partly managed by AWS in the console. Less of the landing zone is visible as code in this repo, which weakens the portfolio evidence. Adds cost and a managed-service dependency for a single-operator lab. |
| **B. Landing Zone Accelerator on AWS (CDK)** | Full IaC landing zone built on Control Tower concepts, maintained by AWS. | Written in CDK, not Terraform. Adds a second IaC language next to the Terraform stack already planned for the other layers. Heavy for a lab account. |
| **C. Control Tower alone, console setup** | Managed landing zone set up by hand. | Fails the "everything as code" rule (section 6.5 of AGENTS.md). Not reproducible. |
| **D. Organizations with Terraform (chosen)** | Organizations, SCPs and security services defined in Terraform. | Full control and visibility. Testable in CI. Needs us to build the log archive, audit account and guardrails ourselves. |

## Consequences

- Positive: every control is code, reviewed by PR, tested in CI and visible for the evidence export (layer 5).
- Positive: the setup matches the exam domains (SCS-C03 Domains 4 and 6) in a form the portfolio can show.
- Negative: more work than Control Tower. The log archive, audit account and baseline guardrails are built by us.
- Negative: no managed drift detection from Control Tower. Drift is covered by a scheduled `terraform plan -detailed-exitcode` check (section 6.4).
- Follow-up: the exam still covers Control Tower. Study it as the managed alternative (Phase 1, Domain 6), and record in the README that this project does not use it.

## Notes

- Control Tower is a managed layer on top of Organizations. It does not replace Organizations.
- Revisit this ADR if the project grows beyond a few accounts, or if a Control Tower guardrail covers a control we cannot easily build.
