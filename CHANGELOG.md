# Changelog

## Unreleased

- SECURITY.md, CODEOWNERS and Dependabot for GitHub Actions, matching the template (#14).

- Recorded main in dev's history; releases into main now use merge commits only, so dev and main stay aligned (#11).

- Landing page cut to one screen: Start with the right problem, one line, Book Discovery. Stylesheet named by content hash, checked by tests/asset-names.sh, so browsers never mix a new page with an old cached stylesheet (#8).

- Full landing page to the altolumo.com standard: header, hero with proof points, how we work, engineering, closing band and contact footer; every text colour meets WCAG 2.2 AA (#4).

- Own required site check (.github/workflows/site.yml): the public repository cannot reach the private shared workflows.

- Removed upgrade-insecure-requests, which broke every asset while HTTPS was pending (GitHub redirects to HTTPS once enforced); added tests/live-check.sh, run after every publish (#1).

- The AltoLumo brand card for GitHub Pages at code.altolumo.com.
