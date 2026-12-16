# Changelog

## Unreleased

- Own required site check (.github/workflows/site.yml): the public repository cannot reach the private shared workflows.

- Removed upgrade-insecure-requests, which broke every asset while HTTPS was pending (GitHub redirects to HTTPS once enforced); added tests/live-check.sh, run after every publish (#1).

- The AltoLumo brand card for GitHub Pages at code.altolumo.com.
