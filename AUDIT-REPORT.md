# Reporte de Auditoría de Código — `index.html`

| | |
|---|---|
| **Proyecto** | N.Castorina Portfolio (`ncastorina.github.io`) |
| **Archivo auditado** | `index.html` (2.366 líneas, ~108 KB) |
| **Fecha** | 11 de diciembre de 2026 |
| **Remediación** | 11 de diciembre de 2026 — todas las fases aplicadas y verificadas (ver [Estado de remediación](#estado-de-remediación)) |
| **Criterios aplicados** | Web Interface Guidelines (Vercel), WCAG 2.1 AA, buenas prácticas de rendimiento web |
| **Severidades** | 🔴 P0 = bug funcional · 🟠 P1 = accesibilidad / rendimiento · 🟡 P2 = UX / mantenibilidad |

> ⚠️ **Nota de versiones:** los números de línea de este reporte corresponden al archivo **original**. Ese snapshot ya no está en el árbol; se recupera del historial con `git show 4f9f91d:index.backup-audit.html > index.backup-audit.html`. Las líneas cambiaron tras la remediación.

---

## Estado de remediación (actualizado 11/12/2026)

**Todas las fases fueron aplicadas y verificadas en Chrome** (consola sin errores, nav activo funcionando, anclas visibles, render sin regresiones). La remediación pasó además una **re-auditoría con revisor de contexto fresco** que detectó y corrigió 3 hallazgos propios (cierres `</h5>` huérfanos, 7 dimensiones de imagen incorrectas, conflictos `role`/`aria-live` y `findLast` sin fallback).

**Registro de decisiones y evidencia:** `.audit-ledger.md` · **Backup del estado original:** `index.backup-audit.html` en el historial de git (commit `4f9f91d`)

### Estado por hallazgo

| # | Hallazgo | Estado |
|---|----------|--------|
| P0-1 | Script de nav activo en `<head>` | ✅ Corregido — movido a fin de `<body>` (DOMContentLoaded + rAF + `passive`); verificado: links activos al hacer scroll |
| P0-2 | Scroll handler sin passive + thrash | ✅ Corregido (rAF throttle + `passive: true`) |
| P0-3 | Comentarios `<!mg` malformados | ✅ Eliminados (6/6) |
| P0-4 | Anclas tapadas por navbar | ✅ Corregido — `scroll-margin-top: 120px` (verificado: título a 138px, navbar 106px) |
| P0-5 | `aria-controls` inválido | ✅ Corregido |
| P0-6 | `aria-expanded` en link Work | ✅ Corregido |
| A-1 | `<html>` sin `lang` | ✅ `lang="en"` |
| A-2 | Sin `<main>` ni skip-link | ✅ Corregido |
| A-3 | Jerarquía de headings rota | ✅ Corregido — 7 títulos de sección a `h2` (h1→h2→h3 balanceado: h2 7/7, h5 40/40) |
| A-4 | Scroll-to-top no accesible | ✅ Corregido (`href` + `aria-label`) |
| A-5 | `minimum-scale=1` (bloquea zoom) | ✅ Corregido |
| A-6 | `fadeIn` sin `prefers-reduced-motion` | ✅ Corregido |
| A-7 | Bullet `🔹` leíble por lectores | ✅ Cambiado a `•` |
| A-8 | `alt="img"` sin significado | ✅ Corregido |
| B-1..B-5 | Formulario: labels, autocomplete, placeholders `…`, `aria-live`, error accionable | ✅ Corregido |
| B-6 | Sin spinner en submit | ⏸ Diferido — requiere tocar el JS de formoid |
| B-7 | Errores inline + foco en primer error | ⏸ Diferido — depende de formoid |
| R-1 | Sin `preconnect` a assets | ✅ Corregido |
| R-2 | Imágenes sin dimensiones (CLS) | ✅ Corregido — dimensiones intrínsecas reales medidas asset por asset (43 imágenes) |
| R-3 | Sin `loading="lazy"` | ✅ Corregido (43 imágenes) |
| R-4 | Hero sin prioridad | ✅ Corregido (`fetchpriority="high"`) |
| R-5 | Bootstrap duplicado | ✅ Corregido (grid + reboot eliminados) |
| R-6 | Limpieza head (X-UA-Compatible) | ✅ Corregido |
| P2 (tabla) | Meta description, OG, `theme-color`, "+ LinkedIn", tipografía, copy, `<br>`, focus-visible | ✅ Corregido |
| P2-3 | `.cs-details-box` con scroll anidado | ⏸ Diferido |
| P2-12 | Secciones anidadas / cierre doble | ⏸ Diferido — riesgo de romper el JS del tema Mobirise |
| P2-13 | Patrón link-thumbnail vs imagen grande | ⏸ Diferido — requiere decisión de diseño |
| — | `translate="no"` en marcas | ⏸ Diferido |

### Hallazgos nuevos post-remediación (re-auditoría)

| # | Hallazgo | Estado |
|---|----------|--------|
| C1/C2 | Cierres `</h5>` huérfanos en secciones Clients y Experience (regresión de la remediación) | ✅ Corregido — h2 7/7, h5 40/40 |
| I1 | 7 imágenes con dimensiones del placeholder y no intrínsecas (CLS real en `scholastic-teachers.jpg`) | ✅ Corregido con dimensiones reales |
| M1 | Selector de fuentes duplicado + selector `.cs-header h4` muerto | ✅ Corregido |
| M2 | `role="alert"` + `aria-live="polite"` conflictivos | ✅ Corregido |
| M3 | `Array.findLast` sin fallback para navegadores viejos | ✅ Corregido (loop `for...of`) |
| L1 | Imágenes estiradas en Testimonials y logos de Clients (regresión de las dimensiones agregadas en Fase 3: el atributo `height` pisaba el `width` del tema) | ✅ Corregido — `height: auto` acotado + `aspect-ratio` por imagen; verificado 0 imágenes deformadas y consola limpia |
| L2 | Imágenes sobredimensionadas: la página descargaba **44.3 MB** en 44 archivos (ej. `contact.jpg` 11 MB servido a 589 px de ancho, `macro.jpg` 6.1 MB a 358 px) | ✅ Corregido — variantes WebP a medida en `assets/images/opt/` (**1.94 MB, -96 %**); ver "Optimización de imágenes" abajo |
| L3 | CSS/JS, lightbox y navbar dependían de `nc-portfolio.netlify.app`, y el fondo de Experience se pedía al dominio | ✅ Corregido — 33 referencias pasan a rutas relativas y `marble.jpg` se sirve local; solo `og:image`/`og:url` quedan absolutos |

### Optimización de imágenes (11/12/2026)

- Se generaron 44 variantes WebP en `assets/images/opt/` con el tamaño exacto que necesita cada slot (`object-fit: cover` × DPR 2, verificado midiendo el layout real en 3 anchos de viewport). Nunca se agrandó ninguna imagen.
- Los `<img>` de la página ahora apuntan a `assets/images/opt/*.webp` (rutas **relativas**, funcionan local y en el deploy).
- Los **originales grandes se archivaron fuera del sitio**; los 20 links "ver tamaño completo" (`<a target="_blank">`) siguen apuntando a `assets/images/`, ahora con versiones optimizadas (ver "Lightbox" abajo). Se descargan solo al hacer clic.
- `width`/`height` de cada `<img>` se sincronizaron con las dimensiones reales del nuevo archivo (0 layout shift: 18/18 cajas idénticas antes/después).
- Ahorros: `contact.jpg` 11 MB → 108 KB · `macro.jpg` 6.1 MB → 107 KB · `2020.jpg` 4.1 MB → 102 KB · `colgate.jpg` 2.9 MB → 53 KB · `brianna.png` 2.3 MB → 12 KB (logo de 64×48).
- Calidad validada con PSNR contra la original reescalada (36–47 dB en casi todos los casos, umbral de pérdida visible ≈ 30 dB) y con correlación sobre 64×64 respecto de la original (≥ 0.979) para descartar cruces de archivos; los logos PNG se guardaron en WebP lossless. No se requirió inspección visual.
- **Peso total de la página: ≈ 44.7 MB → ≈ 2.38 MB** (1.94 MB de imágenes + 396 KB de CSS/JS).
- Limpieza posterior: los 38 originales que quedaron sin ninguna referencia (31.58 MB) y el proyecto Mobirise (`draft/`) se archivan fuera del sitio en `C:\temp\nn-portfolio-2026-original-assets.zip` y se eliminan de la carpeta. La carpeta pasó de 75.2 MB (inicio de la auditoría) a **22.94 MB**, y el deploy solo sube lo que se usa.

### Lightbox "ver tamaño completo" (11/12/2026)

- Los 20 targets de los links `<a target="_blank">` pasaron de **19.85 MB a 2.94 MB** (-85 %). No se usan en `<img>`, así que no afectan la carga inicial ni el layout.
- Regla: tope de 2560 px en el lado largo (sin agrandar) y recompresión JPEG q82 (mozjpeg, progresivo). En PNG se elige el menor entre palette y lossless. Se eliminan los metadatos.
- Excepción: `scholastic-teachers-2.jpg` (760×5574, captura con texto chico) se dejó en su ancho nativo para no volverlo ilegible: 1.36 MB → 403 KB.
- `women-2.jpg` y `google-cloud-2.jpg` ya eran chicos y no mejoraban: quedan igual.
- Originales archivados fuera del sitio en `C:\temp\nn-portfolio-2026-lightbox-originals.zip` (18.5 MB).
- **Carpeta total (sin `.git`): 22.95 MB → 6.66 MB.**

### Pendiente recomendado (fuera de alcance del HTML)

- ✅ ~~Optimizar los "full size" de los lightbox~~ — hecho: 19.85 MB → 2.94 MB (ver "Lightbox" arriba).
- 🟡 `disney-1.png` / `disney-2.png` ya se sirven a 642×760 y el layout pide 866×800: se ven levemente escaladas por falta de un asset mayor.
- Verificar los cambios en el sitio desplegado (nc-portfolio.netlify.app): los nav links `/#ancla` solo anclan correctamente en el dominio real.

---

## Resumen ejecutivo

| Severidad | Cantidad | Área principal |
|---|---|---|
| 🔴 P0 (bugs) | 6 | JS del `<head>`, HTML malformado, navegación |
| 🟠 P1 (a11y + perf) | 14 | Formulario, imágenes, headings, zoom |
| 🟡 P2 (pulido) | 12 | Tipografía, copy, metadatos, estructura |

**El hallazgo más importante:** el script que resalta el link activo del navbar se ejecuta en el `<head>`, antes de que el DOM exista, por lo que **nunca funciona**. Corregirlo es un cambio de 1 línea.

---

## 🔴 P0 — Bugs funcionales

### 1. Script de nav activo se ejecuta antes del DOM (nunca funciona)
- **Líneas:** 625–642
- **Problema:** el `<script>` está en el `<head>` y hace `document.querySelectorAll(".cid-uCOUH5oJxw .navbar-nav .nav-link")` inmediatamente. El `<body>` todavía no fue parseado → `links` queda como array vacío y el handler de scroll nunca encuentra nada.
- **Fix sugerido:**

```html
<!-- mover este bloque justo antes de </body>, o envolverlo en: -->
<script>
  document.addEventListener("DOMContentLoaded", () => { /* ...código actual... */ });
</script>
```

### 2. Scroll handler sin `passive` + layout thrash
- **Líneas:** 634–641
- **Problema:** `addEventListener("scroll", ...)` lee `sec.offsetTop` (layout read) en cada evento de scroll, sin throttle. En páginas largas esto causa jank en móvil.
- **Fix sugerido:** reemplazar por `IntersectionObserver`, o al menos `{ passive: true }` + `requestAnimationFrame`.

### 3. Comentarios HTML malformados (`<!mg`)
- **Líneas:** 816, 890, 964, 1039, 1114, 1189
- **Problema:** `<!mg src="data:image/svg+xml;..."/>` no es un comentario válido (`<!-- -->`); es un *bogus comment* que el navegador traga por accidente. Funciona hoy, pero es HTML inválido y frágil ante cualquier refactor o minificador.
- **Fix:** eliminarlos o reemplazar por `<!-- ... -->`.

### 4. Secciones ancla tapadas por el navbar fijo
- **Líneas:** 654 (`navbar-fixed-top`) y links `/#article04-1`, `/#features04-2`, etc. (678–694)
- **Problema:** al navegar a un ancla, la cabecera fija tapa el título de la sección.
- **Fix sugerido:**

```css
section[id] { scroll-margin-top: 90px; }
```

### 5. `aria-controls` apunta a un id inexistente
- **Líneas:** 666–667
- **Problema:** `aria-controls="navbarNavAltMarkup"` pero el panel colapsable real es `#navbarSupportedContent`.
- **Fix:** `aria-controls="navbarSupportedContent"`.

### 6. `aria-expanded` inválido en link de navegación
- **Línea:** 681
- **Problema:** `<a href="/#features04-2" aria-expanded="false">Work</a>` — `aria-expanded` es para toggles, no para links simples. Los lectores de pantalla anuncian un estado falso.
- **Fix:** eliminar el atributo.

---

## 🟠 P1 — Accesibilidad

### A. Estructura del documento

| # | Línea | Problema | Fix |
|---|-------|----------|-----|
| 1 | 2 | `<html>` sin `lang="en"` (el contenido está en inglés) | `<html lang="en">` |
| 2 | — | No hay `<main>` ni skip-link | Envolver el contenido en `<main>` y agregar skip-link |
| 3 | 740 → 805 → 824 | Jerarquía de headings rota: `h1` → `h4` → (`h5` → `h3` en cards) | Reordenar: `h1` (hero) → `h2` (títulos de sección) → `h3` (títulos de card) → `h4`/`h5` |
| 4 | 2358–2361 | Botón "scroll to top": `<a>` sin `href` (no focusable por teclado) y sin `aria-label` | `<a href="#top" aria-label="Back to top">` |
| 5 | 9 | `minimum-scale=1` en viewport restringe el zoom (falla WCAG 1.4.4) | `width=device-width, initial-scale=1` |
| 6 | 340–343 | Animación `fadeIn` sin respetar `prefers-reduced-motion` | Envolver en `@media (prefers-reduced-motion: no-preference)` |
| 7 | 234 | Bullet decorativo `"🔹"` en `::before` puede ser leído por lectores de pantalla | Usar `"•"` o `content: ""` con background |
| 8 | 1566 | `alt="img"` sin significado | `alt="Scholastic Teachers platform"` |

### B. Formulario de contacto (líneas 2313–2335)

| # | Problema | Fix |
|---|----------|-----|
| 1 | Inputs sin `<label>` (solo `placeholder`; al escribir desaparece la referencia) | Agregar `<label for="...">` o `aria-label` |
| 2 | Sin `autocomplete` | `autocomplete="name"` y `autocomplete="email"` |
| 3 | Placeholders sin ejemplo ni `…` | `"Your name…"`, `"you@example.com…"`, `"Your message…"` |
| 4 | Alertas de éxito/error sin `aria-live` | `aria-live="polite"` en los divs `[data-form-alert]` |
| 5 | Error no accionable: `"Oops...! some problem!"` | `"Something went wrong. Please try again or email us directly."` |
| 6 | Botón submit sin estado de carga | Spinner/disabled durante el envío |
| 7 | Sin estados de error inline ni foco en el primer campo con error | Validar y enfocar el primer error |

---

## 🟠 P1 — Rendimiento

### 1. Sin `preconnect` al dominio de assets
- Todas las imágenes, CSS y JS vienen de `nc-portfolio.netlify.app` (Google Fonts sí tiene preconnect, líneas 23–24).
- **Fix:** `<link rel="preconnect" href="https://nc-portfolio.netlify.app" crossorigin>`

### 2. Imágenes sin dimensiones (CLS)
- ~30 imágenes sin `width`/`height`. Las de case studies (820, 894, 968, 1043, 1118, 1193) tienen `width` pero no `height`.
- **Fix:** agregar ambas dimensiones (conocen el aspect ratio 16:10 → `width="800" height="500"`).

### 3. Sin `loading="lazy"` en imágenes below-the-fold
- Todas las imágenes de proyectos, clientes, testimonios y contacto (líneas 1291–2341) se cargan de inmediato.
- **Fix:** `loading="lazy" decoding="async"` en todas excepto la del hero.

### 4. Imagen del hero sin prioridad
- **Líneas:** 756–760 — es la única imagen above-the-fold.
- **Fix:** `fetchpriority="high"`.

### 5. CSS duplicado
- **Líneas:** 16–18 — se cargan `bootstrap.min.css` + `bootstrap-grid.min.css` + `bootstrap-reboot.min.css`. Los dos últimos ya vienen incluidos en el primero.
- **Fix:** conservar solo `bootstrap.min.css` (ahorra ~30 KB + 2 requests).

### 6. Limpieza general
- Línea 7: `X-UA-Compatible IE=edge` obsoleto → eliminar.
- Verificar caché/compresión del dominio de assets (Netlify ya lo hace por defecto).

---

## 🟡 P2 — UX, contenido y mantenibilidad

| # | Línea | Problema | Fix |
|---|-------|----------|-----|
| 1 | 11 | `<meta name="description">` vacía | Redactar descripción (~155 chars) |
| 2 | — | Faltan Open Graph (`og:title`, `og:image`) y `<meta name="theme-color">` | Agregar para sharing en redes |
| 3 | 483–487 | `.cs-details-box` con `height: 360px` fijo y scroll anidado — mala experiencia en móvil | Considerar `max-height` + `overscroll-behavior: contain` |
| 4 | 750 | `"+ Linkedin"` → `"+ LinkedIn"` (marca) | Corregir; considerar `translate="no"` en nombres de marca |
| 5 | 741 | `"Hi!, I'm"` → `"Hi! I'm"` | Corregir puntuación |
| 6 | Todo el archivo | Apóstrofes mezclados: rectos `'` (línea 2027) y curvos `’` (línea 2309) | Unificar a `’` |
| 7 | 2253 | Testimonial: `"Their motivation"` → `"Her motivation"` (error de concordancia) | Corregir copy |
| 8 | 2283 | `"designer.She"` sin espacio | Corregir |
| 9 | 2253–2257 | Comillas rectas `"` para la cita → usar `“ ”` | Tipografía |
| 10 | 2318 | `"Oops...!"` → usar `…` (carácter ellipsis) | Tipografía |
| 11 | 1265 | `<br>` para espaciado entre secciones | Usar margen CSS |
| 12 | 1826 / 800–1268 | Secciones anidadas y cierre doble de `</section>` (`#nc-case-studies` dentro de `#features04-2`) | Aplanar estructura para mantenibilidad |
| 13 | Varias | Patrón `<a href="imagen-grande"><img src="thumbnail">` — el link abre una imagen distinta a la mostrada | Verificar que sea intencional en cada card |
| 14 | — | Sin estados `:focus-visible` definidos en el CSS inline | Verificar que el tema Mobirise los provea; si no, agregarlos |

---

## ✅ Puntos positivos detectados

- `preconnect` a Google Fonts con `display=swap` ✓
- `rel="noopener noreferrer"` en todos los `target="_blank"` ✓
- `aria-labelledby="cs-heading"` en la sección de case studies ✓
- `aria-label="Toggle navigation"` en el botón hamburguesa ✓
- Inputs con `type="email"` y `required` ✓
- Casi todas las imágenes tienen `alt` descriptivo ✓

---

## Plan de acción sugerido

| Fase | Ítems | Esfuerzo estimado | Estado |
|------|-------|-------------------|--------|
| **1 — Bugs** | P0 #1–#6 | ~2 h | ✅ Ejecutada (11/12/2026) |
| **2 — Accesibilidad crítica** | `lang`, viewport, labels del form, headings, scroll-margin-top | ~4 h | ✅ Ejecutada |
| **3 — Rendimiento** | dimensiones + `lazy` en imágenes, preconnect, CSS duplicado | ~3 h | ✅ Ejecutada |
| **4 — Pulido** | tipografía, copy, metadatos, estructura | ~3 h | ✅ Ejecutada (secciones anidadas diferidas — ver Estado de remediación) |
| **5 — Imágenes** | variantes WebP a medida (DPR 2) + limpieza de masters y Mobirise | ~1 h | ✅ Ejecutada (44.3 MB → 1.94 MB; carpeta 75.2 → 22.94 MB) |

> Nota: los cambios P0 #1 y #4 se pueden verificar localmente abriendo el archivo y comprobando que (a) el link del nav se resalta al hacer scroll y (b) al hacer clic en "About" el título no queda tapado por el navbar. **Ambos verificados en Chrome el 11/12/2026** (ver `.audit-ledger.md` para la evidencia completa).
