## ADR-0001: State and environment layout

**Status:** Accepted

**Context.** Two environments, dev and prod, share one AWS account for this
course. We need separate state per environment, locking, and no secrets in the repo.

**Decision.** One Terraform root, one state file per environment in the
bootstrap bucket: key `portfolio/<env>.tfstate`. Environments differ only by
their `envs/<env>.tfvars`. Locking uses S3 native lock files (`use_lockfile = true`,
Terraform ≥ 1.10). Backend values are passed at `init`, never committed.

**Alternatives considered.** Terraform workspaces: hide the environment in CLI
state, easy to apply to the wrong one. One root per environment: duplicates
code. DynamoDB locking: an extra table that native locking makes unnecessary.

**Consequences.** Every `terraform` command needs `-var-file=envs/<env>.tfvars`
and the matching backend key. CI (ticket 2) encodes both so humans never type
them. Real organisations should use one account per environment; the layout
supports that later by changing only the backend bucket and provider role.
