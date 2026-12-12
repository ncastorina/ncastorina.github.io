# AGENTS.md

Instructions for AI agents (and shortcuts for humans) working in this repo.
Also read `DESIGN.md` before touching styles and `docs/audit/AUDIT-REPORT.md` for the
historical context.

## Context

Single-page static site. **There is no build, no tests, and no package manager.**
"Verify" means: check the markup with grep and open the page in a browser.

`index.html` contains the Mobirise theme (classes `mbr-*`, `cid-*`, `data-bs-version="5.1"`)
and, at the end of `<head>`, a `<style>` block with the entire brand layer. The theme's
CSS/JS lives in `assets/` and is generated: do not edit it by hand.

## Repository

Remote: <https://github.com/ncastorina/ncastorina.github.io> (public). `main` is the
default branch and is not committed to directly: every change goes on a branch + Pull
Request.

The repo uses **SHA-256** (`git rev-parse --show-object-format` → `sha256`). Git cannot
fetch/push between SHA-1 and SHA-256 (`mismatched algorithms`): do not re-initialize the
repo in SHA-1 and do not clone with an old version of Git. Requires Git 2.29 or later
(tested with 2.56.1).

## Hard rules

1. **Mobirise is retired.** Do not regenerate the site, do not reintroduce
   `project.mobirise`, do not "import it again". Changes are made by hand.
2. **Every content `<img>` points to `assets/images/opt/*.webp`** (relative paths).
   Never go back to absolute URLs for images.
3. **Do not delete the 23 loose files in `assets/images/`**: they are the 20 originals
   that the "view full size" links open, plus `nana.png` (og:image), `favicon.png`, and
   `marble.jpg` (Experience background). Do not delete `assets/images/opt/` either:
   without that folder the deploy is left without thumbnails.
4. **The form is handled by formoid** (`data-form-type="formoid"`). Do not add your own
   submit, fetch, or validation logic; only accessible markup (labels, `aria-*`).
5. **Keep the theme classes** (`mbr-*`, `cid-*`, `data-bs-version`) and **do not flatten
   the nested sections** (`#nc-case-studies` lives inside `#features04-2`). The theme's
   JS depends on that structure.
6. **Do not remove `scroll-margin-top: 120px`** on `section[id], article[id]`: it is what
   keeps the fixed navbar from covering the titles when navigating by anchors.
7. **Images: `width`/`height` must be the file's real dimensions** and match the inline
   `aspect-ratio`. The `height: auto` rule for Clients logos and testimonials exists so
   the `height` attribute does not distort the image.
8. **Encoding:** UTF-8 without BOM. `index.html` is LF-only; keep that line ending.
9. **Do not break the minimal footer** (`footer.nc-footer`) or its `padding-bottom: 104px`
   at ≤767 px: it leaves room for the floating `#scrollToTop` button.
10. **Relative URLs:** CSS, JS, images, and lightbox links use relative paths. Only
    `og:image` and `og:url` are absolute on purpose. Do not reintroduce absolute URLs for
    assets; if a theme CSS brings an absolute `url()`, resolve it with an override in the
    inline block (already done for `marble.jpg`).
11. **What gets published is the root of `main`**, as-is, on every push (GitHub Pages,
    "Deploy from a branch" mode). There is no build and no `dist/`. Everything in the
    root becomes public at <https://ncastorina.github.io/>: do not add drafts, site
    duplicates, or files containing data that should not be published. The historical
    documentation lives in `docs/audit/` (also reachable from the domain).

## Minimum verification before calling anything done

```powershell
# 45 images, all from opt/, none pointing at the remote domain
(Select-String index.html -Pattern '<img\b').Count                  # 45
(Select-String index.html -Pattern '<img[^>]+src="https://').Count  # 0
(Select-String index.html -Pattern 'assets/images/opt/').Count      # 45

# the 20 lightbox targets exist locally (must print nothing)
$h = Get-Content -Raw index.html
$lb = [regex]::Matches($h, '<a\b[^>]*href="(?:https://ncastorina\.github\.io/)?assets/images/([^"?#]+)"') |
      ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
$lb | Where-Object { -not (Test-Path (Join-Path 'assets\images' $_)) }

# 0 asset references through the domain; only og:image/og:url stay absolute
(Select-String index.html -Pattern '(href|src)="https://ncastorina\.github\.io').Count  # 0
(Select-String index.html -Pattern 'content="https://ncastorina\.github\.io').Count     # 2
```

And in the browser (Chrome DevTools MCP or manual):

- 45 images, **0 broken** (`naturalWidth > 0`), 0 failing to load.
- Console with no errors.
- At 1281×800, the measured boxes do not change: logo 64×48, hero 230×520, tiles 389×242,
  case studies 358×400 or 564×400, logos 200×45, contact 585×390, testimonials 74×74.
- If anything in the nav was touched: scroll and confirm the active link is highlighted.

## Safe to edit

- The inline `<style>` block in `index.html` (brand layer).
- Copy, metadata, and `alt`.
- Accessibility attributes.

## Handle with care

- `assets/mobirise/css/mbr-additional.css` and `assets/theme/css/style.css`: they belong
  to the theme. Any override goes in the inline block, never in those files.
- `assets/formoid/formoid.min.js`.
- Section structure (see rule 5).

## Known pending items

- Validate the deployed site (nav, form, footer) at <https://ncastorina.github.io/>.
- The 20 lightbox "full size" files are optimized (2560 px cap, ≈ 2.94 MB in total); the
  originals are archived in a zip outside the site.
- `disney-1.png` / `disney-2.png` are served at 642×760 and the layout asks for 866×800:
  they look slightly upscaled because there is no larger asset.
- `.cs-details-box` has a 360 px internal scroll: awkward on mobile, pending redesign.
