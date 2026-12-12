# DESIGN.md — Visual system

How the site looks and why. All values come from the `<style>` block in `index.html`.
If something is not here, it probably comes from the Mobirise theme and should not be
reinvented.

## Principles

1. **Two loaded families:** Inter handles almost everything; Noto Sans appears as an accent in specific titles (case studies, education, projects).
2. **Navy is the anchor:** titles, links, and focus borders. Reading text is blue-gray, never pure black.
3. **Flat surfaces:** white, 1 px border, and a very soft blue shadow. No gradients or decorations.
4. **Air:** plenty of space between sections (72–96 px) and cards separated by 24 px.
5. **A single radius:** 16 px on cards, 12 px on controls and thumbs.

## Tokens

| Token | Value | Use |
|---|---|---|
| `--nc-navy` | `#002A69` | Titles, links, accents |
| `--nc-ink` | `#171717` | Maximum-contrast text |
| `--nc-body` | `#2b303c` | Reading copy |
| `--nc-muted` | `#5a6070` | Subtitles, metadata, footer |
| `--nc-line` | `#dfe5ee` | Card borders and separators |
| `--nc-surface` | `#ffffff` | Card and footer background |
| `--nc-impact-bg` | `#f3f7fc` | Impact block background |
| `--nc-radius` | `16px` | Cards, media, contact image |
| Focus | `#1a73e8` | `outline: 3px solid`, `offset: 2px` |
| Contact (background) | `#19133A` | Defined by the theme in `.cid-uCOU6Fq1eq` |

> `#nc-case-studies` redeclares these same tokens locally (`--navy`, `--line`, etc.).
> That is on purpose: the section is self-contained and does not depend on the rest of
> the theme.

## Typography

Two families loaded from Google Fonts: **Inter** (copy) and **Noto Sans** (titles).

| Role | Font | Size / weight / color |
|---|---|---|
| Hero (H1) | Noto Sans | theme `display-2`, 700, navy, `1.15` |
| Section title | Noto Sans | theme `display-2`, 700, navy, `1.15` |
| Section subtitle | Noto Sans | `1.05rem`, 600, muted |
| Item title (features / team) | Noto Sans | 700, navy |
| Copy / paragraphs | Inter | `0.92rem`, 400, `1.5`, body |
| Case study title (`.cs-title`) | Noto Sans | `1.28rem`, 700, navy, `1.25` |
| Education title (`.edu-title`) | Noto Sans | `1.05rem`, 700, navy |
| Project heading (timeline) | Noto Sans | `0.96rem`, 700, navy |
| Case study lead | Inter | `0.92rem`, muted, `1.48` |
| Case study detail | Inter | `0.86rem` |
| Experience lists | Inter | `0.92rem`, `1.5`, body |
| Footer | Inter | `0.875rem` |

Rules:

- There are two blocks with the **same specificity**: the Inter block comes first and the
  titles block (Noto Sans) comes **after**. If the order is reversed again, titles go back
  to rendering in Inter. Keep the order.
- Overrides use `!important` to beat the theme styles (for example the Contact title uses
  Noto Serif in the theme). Do not remove it.
- Do not introduce a third family or load extra weights from Google Fonts.

## Layout and rhythm

- **Containers:** case studies `1220px`; centered header `680px`; hero text `580px`; footer `960px`.
- **Sections:** the custom layer uses `padding: 72px 24px 96px`; theme sections use the
  `pt-5` / `pb-4` / `pb-5` utilities. Do not swap one for the other.
- **Grids:** case studies 3 columns → 2 at `1024px` → 1 at `680px`; education 2 → 1 at `768px`.
- **Gaps:** 24 px in card grids, 20 px in education, 14 px inside cards.
- **Fixed navbar:** ≈106 px tall; logo `64×48`. That is why `scroll-margin-top: 120px`.
- **Buttons:** 12 px radius; the contact button, `0.8rem 2rem`.

## Components

### Base card
White, `1px --nc-line` border, 16 px radius, shadow `0 8px 24px rgba(0,42,105,.04)`.
Applied to: features (`#features04-2 .item-wrapper`), timeline (`#timeline3-12 .timeline-text-wrapper`), team (`#team2-1y .card-wrapper`), and edu cards.

### Case study card
- Media on top, `aspect-ratio: 16/10`, `object-fit: cover`, radius only on the top corners.
- Body with `padding: 22px`; header (client + title + lead) with `min-height: 126px`
  so the cards line up.
- Detail with `height: 360px` and internal scroll (`::-webkit-scrollbar` 6 px).

### Education (`#content3-1c`)
`edu-card`: horizontal flex, `68×68` thumb with 12 radius, year `0.78rem/600` muted,
title `1.05rem/700` navy, text `0.92rem/1.5`.

### Experience (`#timeline3-12`)
Lists without native bullets: `padding-left: 1.5rem` and a `::before` for the marker.
Project headings in Noto Sans 700, `0.96rem`, navy.

### Contact (`#form03-4`)
Dark background `#19133A`. Left-aligned white title; copy in white at 92 %.
Inputs and textarea with radius 12, white border at 25 %, and no shadow. The contact image
has radius 16 and shadow `0 12px 32px rgba(0,0,0,.22)`.

### Footer
One centered line: copyright + LinkedIn link, `0.875rem`. Top border `--nc-line`.
At ≤767 px it adds `padding-bottom: 104px` so it does not collide with `#scrollToTop`.

## Images

- **Thumbnails:** `assets/images/opt/*.webp`, sized for DPR 2 according to the real box
  (measured at 1440/1281/390 px), with `object-fit: cover`. **An image is never upscaled.**
- **Quality:** photos and screenshots WebP q85; PNGs with transparency in WebP lossless.
- **Attributes:** real `width`/`height` + inline `aspect-ratio`. The real `height` must not
  distort logos or testimonials (that is why the `height: auto` rule exists).
- **Full size:** the 20 "view full size" links open the original in a new tab.
  Do not replace those files with the optimized versions.
- Known exceptions: `disney-1/2` are shown upscaled (there is no larger asset);
  `project-1` is very tall and in its wide box only a strip is visible.

## Accessibility

- `a11y` is not optional: skip link (`.nc-skip-link`), visually-hidden labels
  (`.nc-visually-hidden`), descriptive `alt` on all images.
- Focus always visible: `outline: 3px solid #1a73e8; outline-offset: 2px`.
- Entrance animations only with `prefers-reduced-motion: no-preference`.
- Minimum AA contrast on white and on `#19133A`.

## Do / Don't

| Do | Don't |
|---|---|
| Reuse the tokens and the 16 radius | Invent new colors or radii per section |
| Overrides in the inline `<style>` | Edit `mbr-additional.css` or `theme/style.css` |
| Noto Sans titles + Inter copy | Add a third typeface |
| `opt/` images with real dimensions | Point `<img>` at the domain or at originals |
| Keep the 72/96 rhythm and 24 gaps | Squeeze sections to "gain space" |
| Very soft blue shadow | Hard black shadows or thick borders |
