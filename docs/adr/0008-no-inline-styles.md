## ADR-0008: No inline styles in the CSP

**Status:** Accepted. Supersedes the `style-src` part of ADR-0006.

**Context.** ADR-0006 allowed `'unsafe-inline'` for styles. The security scan
flags it on every run.

**Decision.** `style-src` no longer allows `'unsafe-inline'`. Styles load only from
`'self'`, Google Fonts and cdnjs.

**Alternatives considered.** Hashes for each inline style block: they break on
every content edit. Keep `'unsafe-inline'`: the scan finding stays open.

**Consequences.** Styles load only from `.css` files on the site, Google Fonts
and cdnjs. Inline styles are no longer allowed.
