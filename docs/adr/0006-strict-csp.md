## ADR-0006: Strict CSP, no inline script

**Status:** Accepted

**Context.** The site loads fonts from Google Fonts, icons from cdnjs, and
everything else from itself. `privacy.html` and `terms.html` use inline
`<style>` blocks. `index.html` has six inline `onclick` handlers that call
`goToSection()` and `toggleMenu()`, but neither function is defined anywhere in
the app repo, so those buttons already do nothing.

**Decision.** Enforce the CSP above. Allow `'unsafe-inline'` for styles only,
because the inline style blocks are static and low risk. Do not allow inline
script: the handlers are already broken, and the fix belongs in the app repo
(move the navigation code into a `.js` file served from `'self'`).

**Alternatives considered.** `Content-Security-Policy-Report-Only` first: right
for a large site, but we know every origin this one loads. `'unsafe-inline'`
for scripts: removes most of the CSP's value. Hashes for each handler: locks
in code that does not work.

**Consequences.** The browser console reports CSP blocks when someone clicks
the nav buttons, alongside the existing "not defined" errors. A new external
origin (analytics, a new font) needs a CSP change here first. HSTS cannot be
undone quickly for one year, which is acceptable on the CloudFront domain.
