## ADR-0004: CloudFront on its default domain, PriceClass_100

**Status:** Accepted

**Context.** The site needs HTTPS. A custom domain needs a registered domain,
Route 53 and an ACM certificate in `us-east-1`, which not every learner has.

**Decision.** Serve on the `*.cloudfront.net` domain with the default
certificate. Use `PriceClass_100` (North America and Europe edges). Map the
403 that S3 returns for missing keys behind OAC to a 404 that shows the home page.

**Alternatives considered.** Custom domain now: blocks learners without a
domain. `PriceClass_All`: higher cost, little gain for this audience.
Returning the raw 403: confusing, and leaks that the origin is S3.

**Consequences.** The URL is not branded until a later "your turn" ticket adds
the domain. Visitors far from the included edges get higher latency. Every
missing path shows the home page with status 404.
