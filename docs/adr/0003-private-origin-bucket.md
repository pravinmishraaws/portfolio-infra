## ADR-0003: Private origin bucket, no S3 website hosting

**Status:** Accepted

**Context.** S3 can serve a site directly with static website hosting, but
that endpoint is HTTP-only and requires a public bucket.

**Decision.** The bucket is private with Block Public Access on and ACLs
disabled. It is read only by CloudFront through Origin Access Control. It is
versioned so a bad publish can be rolled back, with noncurrent versions
expiring after 30 days to bound cost.

**Alternatives considered.** S3 website endpoint: no HTTPS, public bucket.
Origin Access Identity: the legacy mechanism, replaced by OAC. Unversioned
bucket: cheaper, but a `sync --delete` mistake is unrecoverable.

**Consequences.** The site is unreachable until CloudFront exists. Directory
paths like `/about/` will not resolve to `index.html` automatically; this
site has only top-level pages, so that is acceptable.
