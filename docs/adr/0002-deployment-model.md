## ADR-0002: Deployment model

**Status:** Accepted

**Context.** An AI agent prepares infrastructure changes. Applies must happen
somewhere the agent cannot reach, with a human decision before production.

**Decision.** GitHub Actions is the only place Terraform applies. Merge to
`main` applies dev automatically. Prod applies only from `workflow_dispatch`,
gated by the `prod` GitHub environment's required reviewer. Each environment
has its own OIDC role whose trust policy accepts only that environment's token.

**Alternatives considered.** Apply all environments on merge: one review
covers prod with no pause to check dev. Long-lived access keys in repo
secrets: leak risk and no per-environment scoping. Atlantis or Terraform
Cloud: another system to run for a two-environment demo.

**Consequences.** A merged change sits in dev until a human promotes it.
Prod drift from dev is visible as the difference between the two PR plan
comments. The kit's `projects/portfolio.json` marks prod `deploy_gate: true`
so the agent stops before prod in every mode.
