## ADR-0005: App and infra deploy separately

**Status:** Accepted

**Context.** The site's content lives in its own repo, owned by a different
team, and changes far more often than the infrastructure.

**Decision.** The infra repo owns a publish workflow that pulls the app repo
at an explicit ref. Content deploys never run Terraform; infra deploys never
upload content. Every publish records the app commit SHA it shipped.

**Alternatives considered.** Upload files with `aws_s3_object` in Terraform:
every typo fix becomes an infra plan. A workflow in the app repo: the app team
would need AWS roles and the bucket name, which belong to infra.
CodePipeline: more moving parts than a 4 MB site needs.

**Consequences.** Rollback is "publish the previous `app_ref`". The app repo
needs no AWS access at all. A content change still needs someone with access
to run this workflow; a later ticket can trigger it from the app repo.
