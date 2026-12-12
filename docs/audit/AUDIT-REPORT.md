# Code Audit Report — `index.html`

| | |
|---|---|
| **Project** | N.Castorina Portfolio (`nc-portfolio.netlify.app`) |
| **Audited file** | `index.html` (2,366 lines, ~108 KB) |
| **Date** | December 11, 2026 |
| **Remediation** | December 11, 2026 — all phases applied and verified (see [Remediation status](#remediation-status)) |
| **Criteria applied** | Web Interface Guidelines (Vercel), WCAG 2.1 AA, web performance best practices |
| **Severities** | 🔴 P0 = functional bug · 🟠 P1 = accessibility / performance · 🟡 P2 = UX / maintainability |

> ⚠️ **Version note:** the line numbers in this report refer to the **original** file (`index.backup-audit.html`). Lines shifted after the remediation.

---

## Remediation status (updated 2026-12-11)

**All phases were applied and verified in Chrome** (clean console, active nav working, visible anchors, render without regressions). The remediation also passed a **re-audit by a fresh-context reviewer** that found and fixed 3 findings of its own (orphan `</h5>` closings, 7 wrong image dimensions, `role`/`aria-live` conflicts and `findLast` without a fallback).

**Decision log and evidence:** `.audit-ledger.md` · **Backup of the original state:** `index.backup-audit.html`

### Status by finding

| # | Finding | Status |
|---|----------|--------|
| P0-1 | Active nav script in `<head>` | ✅ Fixed — moved to the end of `<body>` (DOMContentLoaded + rAF + `passive`); verified: links become active on scroll |
| P0-2 | Scroll handler without passive + thrash | ✅ Fixed (rAF throttle + `passive: true`) |
| P0-3 | Malformed `<!mg` comments | ✅ Removed (6/6) |
| P0-4 | Anchors covered by navbar | ✅ Fixed — `scroll-margin-top: 120px` (verified: title at 138px, navbar 106px) |
| P0-5 | Invalid `aria-controls` | ✅ Fixed |
| P0-6 | `aria-expanded` on Work link | ✅ Fixed |
| A-1 | `<html>` without `lang` | ✅ `lang="en"` |
| A-2 | No `<main>` and no skip-link | ✅ Fixed |
| A-3 | Broken heading hierarchy | ✅ Fixed — 7 section titles promoted to `h2` (h1→h2→h3 balanced: h2 7/7, h5 40/40) |
| A-4 | Scroll-to-top not accessible | ✅ Fixed (`href` + `aria-label`) |
| A-5 | `minimum-scale=1` (blocks zoom) | ✅ Fixed |
| A-6 | `fadeIn` without `prefers-reduced-motion` | ✅ Fixed |
| A-7 | `🔹` bullet read by screen readers | ✅ Changed to `•` |
| A-8 | `alt="img"` with no meaning | ✅ Fixed |
| B-1..B-5 | Form: labels, autocomplete, `…` placeholders, `aria-live`, actionable error | ✅ Fixed |
| B-6 | No spinner on submit | ⏸ Deferred — requires touching formoid's JS |
| B-7 | Inline errors + focus on first error | ⏸ Deferred — depends on formoid |
| R-1 | No `preconnect` to assets | ✅ Fixed |
| R-2 | Images without dimensions (CLS) | ✅ Fixed — real intrinsic dimensions measured asset by asset (43 images) |
| R-3 | No `loading="lazy"` | ✅ Fixed (43 images) |
| R-4 | Hero without priority | ✅ Fixed (`fetchpriority="high"`) |
| R-5 | Duplicate Bootstrap | ✅ Fixed (grid + reboot removed) |
| R-6 | Head cleanup (X-UA-Compatible) | ✅ Fixed |
| P2 (table) | Meta description, OG, `theme-color`, "+ LinkedIn", typography, copy, `<br>`, focus-visible | ✅ Fixed |
| P2-3 | `.cs-details-box` with nested scroll | ⏸ Deferred |
| P2-12 | Nested sections / double closing | ⏸ Deferred — risk of breaking the Mobirise theme JS |
| P2-13 | Link-thumbnail vs large-image pattern | ⏸ Deferred — needs a design decision |
| — | `translate="no"` on brands | ⏸ Deferred |

### New findings after remediation (re-audit)

| # | Finding | Status |
|---|----------|--------|
| C1/C2 | Orphan `</h5>` closings in the Clients and Experience sections (remediation regression) | ✅ Fixed — h2 7/7, h5 40/40 |
| I1 | 7 images with placeholder dimensions instead of intrinsic ones (real CLS in `scholastic-teachers.jpg`) | ✅ Fixed with real dimensions |
| M1 | Duplicate font selector + dead `.cs-header h4` selector | ✅ Fixed |
| M2 | Conflicting `role="alert"` + `aria-live="polite"` | ✅ Fixed |
| M3 | `Array.findLast` without a fallback for old browsers | ✅ Fixed (`for...of` loop) |
| L1 | Stretched images in Testimonials and Clients logos (regression from the dimensions added in Phase 3: the `height` attribute overrode the theme's `width`) | ✅ Fixed — scoped `height: auto` + per-image `aspect-ratio`; verified 0 distorted images and a clean console |
| L2 | Oversized images: the page downloaded **44.3 MB** across 44 files (e.g. `contact.jpg` 11 MB served at 589 px wide, `macro.jpg` 6.1 MB at 358 px) | ✅ Fixed — purpose-made WebP variants in `assets/images/opt/` (**1.94 MB, -96 %**); see "Image optimization" below |
| L3 | CSS/JS, lightbox, and navbar depended on `nc-portfolio.netlify.app`, and the Experience background was requested from the domain | ✅ Fixed — 33 references moved to relative paths and `marble.jpg` is served locally; only `og:image`/`og:url` remain absolute |

### Image optimization (2026-12-11)

- 44 WebP variants were generated in `assets/images/opt/` at the exact size each slot needs (`object-fit: cover` × DPR 2, verified by measuring the real layout at 3 viewport widths). No image was ever upscaled.
- The page's `<img>` tags now point to `assets/images/opt/*.webp` (relative paths, working both locally and on the deploy).
- The **large originals were archived outside the site**; the 20 "view full size" links (`<a target="_blank">`) still point to `assets/images/`, now with optimized versions (see "Lightbox" below). They are downloaded only on click.
- `width`/`height` on every `<img>` were synced with the real dimensions of the new file (0 layout shift: 18/18 boxes identical before/after).
- Savings: `contact.jpg` 11 MB → 108 KB · `macro.jpg` 6.1 MB → 107 KB · `2020.jpg` 4.1 MB → 102 KB · `colgate.jpg` 2.9 MB → 53 KB · `brianna.png` 2.3 MB → 12 KB (64×48 logo).
- Quality validated with PSNR against the rescaled original (36–47 dB in almost all cases, visible-loss threshold ≈ 30 dB) and with correlation over 64×64 against the original (≥ 0.979) to rule out file mix-ups; PNG logos were saved as WebP lossless. No visual inspection was required.
- **Total page weight: ≈ 44.7 MB → ≈ 2.38 MB** (1.94 MB of images + 396 KB of CSS/JS).
- Later cleanup: the 38 originals that were left without any reference (31.58 MB) and the Mobirise project (`draft/`) were archived outside the site in `C:\temp\nn-portfolio-2026-original-assets.zip` and removed from the folder. The folder went from 75.2 MB (audit start) to **22.94 MB**, and the deploy only uploads what is used.

### "View full size" lightbox (2026-12-11)

- The 20 targets of the `<a target="_blank">` links went from **19.85 MB to 2.94 MB** (-85 %). They are not used in `<img>`, so they do not affect initial load or layout.
- Rule: 2560 px cap on the long side (no upscaling) and JPEG recompression q82 (mozjpeg, progressive). For PNG, the smaller of palette and lossless is chosen. Metadata is stripped.
- Exception: `scholastic-teachers-2.jpg` (760×5574, a screenshot with small text) was left at its native width to avoid making it illegible: 1.36 MB → 403 KB.
- `women-2.jpg` and `google-cloud-2.jpg` were already small and did not improve: left as-is.
- Originals archived outside the site in `C:\temp\nn-portfolio-2026-lightbox-originals.zip` (18.5 MB).
- **Total folder (without `.git`): 22.95 MB → 6.66 MB.**

### Recommended pending work (outside the HTML's scope)

- ✅ ~~Optimize the lightbox "full size" files~~ — done: 19.85 MB → 2.94 MB (see "Lightbox" above).
- 🟡 `disney-1.png` / `disney-2.png` are already served at 642×760 and the layout asks for 866×800: they look slightly upscaled for lack of a larger asset.
- Verify the changes on the deployed site (nc-portfolio.netlify.app): the `/#anchor` nav links only anchor correctly on the real domain.

---

## Executive summary

| Severity | Count | Main area |
|---|---|---|
| 🔴 P0 (bugs) | 6 | `<head>` JS, malformed HTML, navigation |
| 🟠 P1 (a11y + perf) | 14 | Form, images, headings, zoom |
| 🟡 P2 (polish) | 12 | Typography, copy, metadata, structure |

**The most important finding:** the script that highlights the active navbar link runs in `<head>`, before the DOM exists, so it **never works**. Fixing it is a 1-line change.

---

## 🔴 P0 — Functional bugs

### 1. Active nav script runs before the DOM (never works)
- **Lines:** 625–642
- **Problem:** the `<script>` is in `<head>` and immediately runs `document.querySelectorAll(".cid-uCOUH5oJxw .navbar-nav .nav-link")`. `<body>` has not been parsed yet → `links` ends up as an empty array and the scroll handler never finds anything.
- **Suggested fix:**

```html
<!-- move this block right before </body>, or wrap it in: -->
<script>
  document.addEventListener("DOMContentLoaded", () => { /* ...current code... */ });
</script>
```

### 2. Scroll handler without `passive` + layout thrash
- **Lines:** 634–641
- **Problem:** `addEventListener("scroll", ...)` reads `sec.offsetTop` (a layout read) on every scroll event, without throttling. On long pages this causes jank on mobile.
- **Suggested fix:** replace it with `IntersectionObserver`, or at least `{ passive: true }` + `requestAnimationFrame`.

### 3. Malformed HTML comments (`<!mg`)
- **Lines:** 816, 890, 964, 1039, 1114, 1189
- **Problem:** `<!mg src="data:image/svg+xml;..."/>` is not a valid comment (`<!-- -->`); it is a *bogus comment* that the browser swallows by accident. It works today, but it is invalid HTML and fragile against any refactor or minifier.
- **Fix:** remove them or replace them with `<!-- ... -->`.

### 4. Anchor sections covered by the fixed navbar
- **Lines:** 654 (`navbar-fixed-top`) and the `/#article04-1`, `/#features04-2`, etc. links (678–694)
- **Problem:** when navigating to an anchor, the fixed header covers the section title.
- **Suggested fix:**

```css
section[id] { scroll-margin-top: 90px; }
```

### 5. `aria-controls` points to a nonexistent id
- **Lines:** 666–667
- **Problem:** `aria-controls="navbarNavAltMarkup"` but the real collapsible panel is `#navbarSupportedContent`.
- **Fix:** `aria-controls="navbarSupportedContent"`.

### 6. Invalid `aria-expanded` on a navigation link
- **Line:** 681
- **Problem:** `<a href="/#features04-2" aria-expanded="false">Work</a>` — `aria-expanded` is for toggles, not for plain links. Screen readers announce a false state.
- **Fix:** remove the attribute.

---

## 🟠 P1 — Accessibility

### A. Document structure

| # | Line | Problem | Fix |
|---|-------|----------|-----|
| 1 | 2 | `<html>` without `lang="en"` (the content is in English) | `<html lang="en">` |
| 2 | — | No `<main>` and no skip-link | Wrap the content in `<main>` and add a skip-link |
| 3 | 740 → 805 → 824 | Broken heading hierarchy: `h1` → `h4` → (`h5` → `h3` inside cards) | Reorder: `h1` (hero) → `h2` (section titles) → `h3` (card titles) → `h4`/`h5` |
| 4 | 2358–2361 | "Scroll to top" button: `<a>` without `href` (not keyboard-focusable) and without `aria-label` | `<a href="#top" aria-label="Back to top">` |
| 5 | 9 | `minimum-scale=1` in the viewport restricts zoom (fails WCAG 1.4.4) | `width=device-width, initial-scale=1` |
| 6 | 340–343 | `fadeIn` animation ignoring `prefers-reduced-motion` | Wrap it in `@media (prefers-reduced-motion: no-preference)` |
| 7 | 234 | Decorative `"🔹"` bullet in `::before` may be read by screen readers | Use `"•"` or `content: ""` with a background |
| 8 | 1566 | `alt="img"` with no meaning | `alt="Scholastic Teachers platform"` |

### B. Contact form (lines 2313–2335)

| # | Problem | Fix |
|---|----------|-----|
| 1 | Inputs without a `<label>` (only `placeholder`; the reference disappears as you type) | Add `<label for="...">` or `aria-label` |
| 2 | No `autocomplete` | `autocomplete="name"` and `autocomplete="email"` |
| 3 | Placeholders without an example or `…` | `"Your name…"`, `"you@example.com…"`, `"Your message…"` |
| 4 | Success/error alerts without `aria-live` | `aria-live="polite"` on the `[data-form-alert]` divs |
| 5 | Non-actionable error: `"Oops...! some problem!"` | `"Something went wrong. Please try again or email us directly."` |
| 6 | Submit button without a loading state | Spinner/disabled during submission |
| 7 | No inline error states and no focus on the first invalid field | Validate and focus the first error |

---

## 🟠 P1 — Performance

### 1. No `preconnect` to the assets domain
- All images, CSS, and JS come from `nc-portfolio.netlify.app` (Google Fonts does have a preconnect, lines 23–24).
- **Fix:** `<link rel="preconnect" href="https://nc-portfolio.netlify.app" crossorigin>`

### 2. Images without dimensions (CLS)
- ~30 images without `width`/`height`. The case study ones (820, 894, 968, 1043, 1118, 1193) have `width` but no `height`.
- **Fix:** add both dimensions (the 16:10 aspect ratio is known → `width="800" height="500"`).

### 3. No `loading="lazy"` on below-the-fold images
- All project, client, testimonial, and contact images (lines 1291–2341) load immediately.
- **Fix:** `loading="lazy" decoding="async"` on all except the hero image.

### 4. Hero image without priority
- **Lines:** 756–760 — it is the only above-the-fold image.
- **Fix:** `fetchpriority="high"`.

### 5. Duplicate CSS
- **Lines:** 16–18 — `bootstrap.min.css` + `bootstrap-grid.min.css` + `bootstrap-reboot.min.css` are all loaded. The last two are already included in the first.
- **Fix:** keep only `bootstrap.min.css` (saves ~30 KB + 2 requests).

### 6. General cleanup
- Line 7: obsolete `X-UA-Compatible IE=edge` → remove.
- Verify caching/compression on the assets domain (Netlify already does this by default).

---

## 🟡 P2 — UX, content, and maintainability

| # | Line | Problem | Fix |
|---|-------|----------|-----|
| 1 | 11 | Empty `<meta name="description">` | Write a description (~155 chars) |
| 2 | — | Missing Open Graph (`og:title`, `og:image`) and `<meta name="theme-color">` | Add them for social sharing |
| 3 | 483–487 | `.cs-details-box` with a fixed `height: 360px` and nested scroll — bad on mobile | Consider `max-height` + `overscroll-behavior: contain` |
| 4 | 750 | `"+ Linkedin"` → `"+ LinkedIn"` (brand) | Fix; consider `translate="no"` on brand names |
| 5 | 741 | `"Hi!, I'm"` → `"Hi! I'm"` | Fix punctuation |
| 6 | Whole file | Mixed apostrophes: straight `'` (line 2027) and curly `’` (line 2309) | Unify to `’` |
| 7 | 2253 | Testimonial: `"Their motivation"` → `"Her motivation"` (agreement error) | Fix the copy |
| 8 | 2283 | `"designer.She"` missing a space | Fix |
| 9 | 2253–2257 | Straight `"` quotes for the quotation → use `“ ”` | Typography |
| 10 | 2318 | `"Oops...!"` → use `…` (ellipsis character) | Typography |
| 11 | 1265 | `<br>` used for spacing between sections | Use a CSS margin |
| 12 | 1826 / 800–1268 | Nested sections and double `</section>` closing (`#nc-case-studies` inside `#features04-2`) | Flatten the structure for maintainability |
| 13 | Several | `<a href="large-image"><img src="thumbnail">` pattern — the link opens an image different from the one shown | Verify it is intentional on every card |
| 14 | — | No `:focus-visible` states defined in the inline CSS | Verify the Mobirise theme provides them; if not, add them |

---

## ✅ Positive points found

- `preconnect` to Google Fonts with `display=swap` ✓
- `rel="noopener noreferrer"` on every `target="_blank"` ✓
- `aria-labelledby="cs-heading"` on the case studies section ✓
- `aria-label="Toggle navigation"` on the hamburger button ✓
- Inputs with `type="email"` and `required` ✓
- Almost all images have a descriptive `alt` ✓

---

## Suggested action plan

| Phase | Items | Estimated effort | Status |
|------|-------|------------------|--------|
| **1 — Bugs** | P0 #1–#6 | ~2 h | ✅ Executed (2026-12-11) |
| **2 — Critical accessibility** | `lang`, viewport, form labels, headings, scroll-margin-top | ~4 h | ✅ Executed |
| **3 — Performance** | dimensions + `lazy` on images, preconnect, duplicate CSS | ~3 h | ✅ Executed |
| **4 — Polish** | typography, copy, metadata, structure | ~3 h | ✅ Executed (nested sections deferred — see Remediation status) |
| **5 — Images** | purpose-made WebP variants (DPR 2) + cleanup of masters and Mobirise | ~1 h | ✅ Executed (44.3 MB → 1.94 MB; folder 75.2 → 22.94 MB) |

> Note: P0 #1 and #4 can be verified locally by opening the file and checking that (a) the nav link is highlighted on scroll and (b) clicking "About" does not leave the title covered by the navbar. **Both verified in Chrome on 2026-12-11** (see `.audit-ledger.md` for the full evidence).
