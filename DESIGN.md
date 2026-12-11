# DESIGN.md — Sistema visual

Cómo se ve el sitio y por qué. Todos los valores salen del bloque `<style>` de `index.html`.
Si algo no está acá, probablemente viene del tema Mobirise y no se debe reinventar.

## Principios

1. **Dos familias cargadas:** Inter resuelve casi todo; Noto Sans aparece como acento en títulos puntuales (case study, educación, proyectos).
2. **El navy es el ancla:** títulos, links y bordes de foco. El texto de lectura es gris azulado, nunca negro puro.
3. **Superficies planas:** blanco, borde de 1 px y una sombra azul muy suave. Sin gradientes ni adornos.
4. **Aire:** mucho espacio entre secciones (72–96 px) y tarjetas separadas por 24 px.
5. **Un solo radio:** 16 px en tarjetas, 12 px en controles y thumbs.

## Tokens

| Token | Valor | Uso |
|---|---|---|
| `--nc-navy` | `#002A69` | Títulos, links, acentos |
| `--nc-ink` | `#171717` | Texto de máximo contraste |
| `--nc-body` | `#2b303c` | Copy de lectura |
| `--nc-muted` | `#5a6070` | Subtítulos, metadatos, footer |
| `--nc-line` | `#dfe5ee` | Bordes de tarjetas y separadores |
| `--nc-surface` | `#ffffff` | Fondo de tarjetas y footer |
| `--nc-impact-bg` | `#f3f7fc` | Fondo de bloques de impacto |
| `--nc-radius` | `16px` | Tarjetas, media, imagen de contacto |
| Foco | `#1a73e8` | `outline: 3px solid`, `offset: 2px` |
| Contacto (fondo) | `#19133A` | Definido por el tema en `.cid-uCOU6Fq1eq` |

> `#nc-case-studies` redeclara estos mismos tokens de forma local (`--navy`, `--line`, etc.).
> Es a propósito: la sección es autocontenida y no depende del resto del tema.

## Tipografía

Dos familias cargadas de Google Fonts: **Inter** (casi todo) y **Noto Sans** (acento en
títulos puntuales).

| Rol | Fuente efectiva | Tamaño / peso / color |
|---|---|---|
| Hero (H1) | Inter | `display-2` del tema, 700, navy, `1.15` |
| Título de sección | Inter | `display-2` del tema, 700, navy, `1.15` |
| Subtítulo de sección | Inter | `1.05rem`, 600, muted |
| Título de ítem (features / team) | Inter | 700, navy |
| Copy / párrafos | Inter | `0.92rem`, 400, `1.5`, body |
| Título de case study (`.cs-title`) | Noto Sans | `1.28rem`, 700, navy, `1.25` |
| Título de educación (`.edu-title`) | Noto Sans | `1.05rem`, 700, navy |
| Encabezado de proyecto (timeline) | Noto Sans | `0.96rem`, 700, navy |
| Lead de case study | Inter | `0.92rem`, muted, `1.48` |
| Detalle de case study | Inter | `0.86rem` |
| Listas de experiencia | Inter | `0.92rem`, `1.5`, body |
| Footer | Inter | `0.875rem` |

> **Deuda conocida (no corregida):** el CSS declara Noto Sans para todos los títulos, pero
> `body .mbr-fonts-style` (Inter) tiene la misma especificidad, se declara después y gana el
> empate. Por eso `h1`, `h2` y `.item-title` renderizan Inter, y Noto Sans solo aparece donde
> el selector es más específico (`.cs-title`, `.edu-title`, `.timeline-project-heading`).
> Es un comportamiento **preexistente** (ya estaba en `index.backup-audit.html`) y está en
> producción: corregirlo cambia el aspecto de todos los títulos, así que requiere una
> decisión de diseño, no un "fix" silencioso.

Reglas:

- Cualquier override de fuentes va con `!important` en el bloque inline: el tema declara
  familias propias (por ejemplo **Noto Serif** en el título de Contacto) y sin el override
  se rompe la unidad tipográfica.
- No introducir una tercera familia ni cargar pesos extra de Google Fonts.
- Si se decide que los títulos sean Noto Sans, mover el bloque de títulos **después** del
  bloque de Inter (o subir su especificidad) y revisar el sitio completo.

## Layout y ritmo

- **Contenedores:** case studies `1220px`; header centrado `680px`; texto del hero `580px`; footer `960px`.
- **Secciones:** la capa propia usa `padding: 72px 24px 96px`; las del tema usan utilidades
  `pt-5` / `pb-4` / `pb-5`. No reemplazar unas por otras.
- **Grillas:** case studies 3 columnas → 2 a `1024px` → 1 a `680px`; educación 2 → 1 a `768px`.
- **Gaps:** 24 px en grillas de tarjetas, 20 px en educación, 14 px dentro de las tarjetas.
- **Navbar fijo:** ≈106 px de alto; logo `64×48`. Por eso `scroll-margin-top: 120px`.
- **Botones:** radio 12 px; el botón de contacto, `0.8rem 2rem`.

## Componentes

### Tarjeta base
Blanco, borde `1px --nc-line`, radio 16 px, sombra `0 8px 24px rgba(0,42,105,.04)`.
Se aplica a: features (`#features04-2 .item-wrapper`), timeline (`#timeline3-12 .timeline-text-wrapper`), team (`#team2-1y .card-wrapper`) y edu cards.

### Case study card
- Media arriba, `aspect-ratio: 16/10`, `object-fit: cover`, radio solo en las esquinas superiores.
- Cuerpo con `padding: 22px`; cabecera (cliente + título + lead) con `min-height: 126px`
  para que las tarjetas queden alineadas.
- Detalle con `height: 360px` y scroll interno (`::-webkit-scrollbar` 6 px).

### Educación (`#content3-1c`)
`edu-card`: flex horizontal, thumb de `68×68` con radio 12, año `0.78rem/600` muted,
título `1.05rem/700` navy, texto `0.92rem/1.5`.

### Experiencia (`#timeline3-12`)
Listas sin bullet nativo: `padding-left: 1.5rem` y un `::before` para el marcador.
Encabezados de proyecto en Noto Sans 700, `0.96rem`, navy.

### Contacto (`#form03-4`)
Fondo oscuro `#19133A`. Título blanco alineado a la izquierda; copy blanco al 92 %.
Inputs y textarea con radio 12, borde blanco al 25 % y sin sombra. La imagen de contacto
tiene radio 16 y sombra `0 12px 32px rgba(0,0,0,.22)`.

### Footer
Una línea centrada: copyright + link a LinkedIn, `0.875rem`. Borde superior `--nc-line`.
En ≤767 px suma `padding-bottom: 104px` para no chocar con `#scrollToTop`.

## Imágenes

- **Miniaturas:** `assets/images/opt/*.webp`, dimensionadas para DPR 2 según la caja real
  (medida en 1440/1281/390 px), con `object-fit: cover`. **Nunca se agranda** una imagen.
- **Calidad:** fotos y capturas WebP q85; PNG con transparencia en WebP lossless.
- **Atributos:** `width`/`height` reales + `aspect-ratio` inline. El `height` real no debe
  deformar logos ni testimonios (por eso existe la regla `height: auto`).
- **Full size:** los 20 links "ver tamaño completo" abren el original en pestaña nueva.
  No reemplazar esos archivos por las versiones optimizadas.
- Excepciones conocidas: `disney-1/2` se muestran upscaleadas (no hay asset mayor);
  `project-1` es muy alto y en su caja ancha solo se ve una franja.

## Accesibilidad

- `a11y` no es opcional: skip link (`.nc-skip-link`), labels visually-hidden
  (`.nc-visually-hidden`), `alt` descriptivo en todas las imágenes.
- Foco visible siempre: `outline: 3px solid #1a73e8; outline-offset: 2px`.
- Animaciones de entrada solo con `prefers-reduced-motion: no-preference`.
- Contraste mínimo AA sobre blanco y sobre `#19133A`.

## Hacer / No hacer

| Sí | No |
|---|---|
| Reusar los tokens y el radio 16 | Inventar colores o radios nuevos por sección |
| Overrides en el `<style>` inline | Editar `mbr-additional.css` o `theme/style.css` |
| Noto Sans títulos + Inter copy | Agregar una tercera tipografía |
| Imágenes `opt/` con dimensiones reales | Apuntar `<img>` al dominio o a originales |
| Mantener el ritmo 72/96 y gaps de 24 | Apretar secciones para "ganar espacio" |
| Sombra azul muy suave | Sombras negras duras o bordes gruesos |
