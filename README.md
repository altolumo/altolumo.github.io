# AltoLumo on GitHub Pages

The AltoLumo brand card at code.altolumo.com, served by GitHub Pages from this repository. Static HTML with no build step and no scripts.

## What is here

- `index.html`: the brand card. Copy is verbatim from the live site source (web-altolumo, dev).
- `404.html`: the page GitHub Pages shows for an unknown address.
- `assets/`: styles, the AltoLumo mark, the icon kit and self-hosted Inter (SIL Open Font License, see `docs/fonts-license-inter.txt`).

## Checks

The shared AltoLumo CI runs html-validate and an internal link check on every pull request. Before release: Lighthouse on mobile scored 100 for accessibility, best practices, SEO and agentic browsing (2026-12-15), and every text colour pair meets WCAG 2.2 AA.

## Change it

Issue, branch from dev, pull request into dev, then a pull request from dev into main, which publishes.
