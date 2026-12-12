# Portfolio — Natalia Castorina

One-page portfolio for **Natalia Castorina** (UX/UI & AI Product Designer), published at
<https://ncastorina.github.io/>.

It is a **static** site: a single `index.html` holding the content and a brand layer
(inline `<style>` block), plus a Bootstrap 5.1 / Mobirise theme frozen in `assets/`.
There is no build, no `package.json`, and no dependencies to install: edit the HTML and
publish.

## Structure

```
index.html                  Content + brand layer (inline <style> block)
assets/
  bootstrap/ dropdown/ formoid/ smoothscroll/ socicon/ theme/ ytplayer/
  images/                   20 optimized full-size lightbox images + nana.png (og:image) + favicon.png + marble.jpg
  images/opt/               44 WebP files loaded by the page (1.94 MB)
README.md                   This file
DESIGN.md                   Visual system: tokens, typography, components
AGENTS.md                   Rules for anyone (human or AI) editing the repo
docs/audit/
  AUDIT-REPORT.md           Audit findings and remediation status (historical)
  .audit-ledger.md          Decision log with evidence (historical)
.gitignore                  Excludes leftovers from old manual deploys
```

## View locally

No installation required. It is best to use a local server (not `file://`) so the nav
links work: they are of the `/#anchor` kind, which anchor within the same page.

```bash
npx serve .
# or
python -m http.server 8080
```

Then open <http://localhost:8080>.

> The whole site uses relative paths: CSS, JS, images, and the "view full size" links.
> Only `og:image` and `og:url` keep the absolute URL, because social network crawlers
> need the full domain.

## Repository

Code at <https://github.com/ncastorina/ncastorina.github.io> (public, default branch
`main`). Changes go on a branch and are integrated through a Pull Request; nothing is
committed directly to `main`.

> The repo uses **SHA-256** as its object format (`git rev-parse --show-object-format` →
> `sha256`). Git cannot fetch/push between SHA-1 and SHA-256 (`mismatched algorithms`):
> it requires Git 2.29 or later (tested with 2.56.1) and the repo must not be recreated
> in SHA-1.

## Publish

GitHub Pages publishes **the root of `main`** automatically on every push: there is no
build, no `dist/` folder, and no manual step. Merging the Pull Request is enough.

> Because Pages serves the whole root, **everything in the root is public** on the domain
> (including this README and the documentation `.md` files). Do not add drafts, site
> duplicates, or files containing data that should not be published.
>
> If in the future only `index.html` + `assets/` should be published, the way to do it is
> a GitHub Actions workflow that builds an artifact (`actions/deploy-pages`); it requires
> changing **Settings → Pages → Source** to "GitHub Actions".

| Concept | Value |
|---|---|
| Published folder size | ≈ 6.7 MB |
| Initial download (images + CSS/JS) | ≈ 2.38 MB |
| Page images | 44 WebP · 1.94 MB |
| "View full size" images | 20 optimized · 2.94 MB · only on click |

## Status

- Audit fully applied (P0, accessibility, form, performance, P2).
- CSS/JS, "view full size" links, and the Experience background use **relative** paths:
  the site no longer depends on the domain to render. `marble.jpg` is served locally.
- Optimized images: **44.3 MB → 1.94 MB** (-96 %), with no layout changes.
- Lightbox full-size images: **19.85 MB → 2.94 MB** (-85 %), capped at 2560 px.
- Folder reduced from 75.2 MB to ≈ 6.7 MB (the original masters, the original full-size
  files, and the Mobirise project were archived outside the site).
- Pre-audit snapshot removed: still recoverable from git history.

## Documentation

| File | Purpose |
|---|---|
| `docs/audit/AUDIT-REPORT.md` | What was found and what was fixed (historical) |
| `docs/audit/.audit-ledger.md` | Decisions and evidence for each phase (historical) |
| `AGENTS.md` | Operating rules and verification before calling anything done |
| `DESIGN.md` | How it looks and why: tokens and visual patterns |

## Mobirise

The site was generated with Mobirise, but **Mobirise is retired**: the project is not
reopened and the site is not regenerated. All changes are made by hand on `index.html`
and its `<style>` block.
