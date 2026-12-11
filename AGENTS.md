# AGENTS.md

Instrucciones para agentes de IA (y atajos para humanos) que trabajen en este repo.
Leer también `DESIGN.md` antes de tocar estilos y `AUDIT-REPORT.md` para el contexto histórico.

## Contexto

Sitio estático de una sola página. **No hay build, ni tests, ni gestor de paquetes.**
"Verificar" significa: revisar el markup con grep y abrir la página en un navegador.

`index.html` contiene el tema Mobirise (clases `mbr-*`, `cid-*`, `data-bs-version="5.1"`)
y, al final del `<head>`, un bloque `<style>` con toda la capa de marca. Los CSS/JS del
tema viven en `assets/` y son generados: no se editan a mano.

## Repositorio

Remoto: <https://github.com/ncastorina/nc-portfolio> (privado). `main` es la rama por
defecto y no se commitea directo: cada cambio va en un branch + Pull Request.

El repo usa **SHA-256** (`git rev-parse --show-object-format` → `sha256`). Git no puede
hacer fetch/push entre SHA-1 y SHA-256 (`mismatched algorithms`): no re-inicializar el repo
en SHA-1 ni clonar con una versión vieja de Git. Requiere Git 2.29 o superior (probado con
2.56.1).

## Reglas duras

1. **Mobirise está retirado.** No regenerar el sitio, no reintroducir `project.mobirise`,
   no "volver a importar". Los cambios se hacen a mano.
2. **Toda `<img>` de contenido apunta a `assets/images/opt/*.webp`** (rutas relativas).
   Nunca volver a URLs absolutas para imágenes.
3. **No borrar los 23 archivos sueltos de `assets/images/`**: son los 20 originales que
   abren los links "ver tamaño completo", más `nana.png` (og:image), `favicon.png` y
   `marble.jpg` (fondo de Experience). Tampoco borrar `assets/images/opt/`: sin esa
   carpeta el deploy queda sin miniaturas.
4. **El formulario lo maneja formoid** (`data-form-type="formoid"`). No agregar lógica de
   submit, fetch ni validación propia; solo markup accesible (labels, `aria-*`).
5. **Mantener las clases del tema** (`mbr-*`, `cid-*`, `data-bs-version`) y **no aplanar
   las secciones anidadas** (`#nc-case-studies` vive dentro de `#features04-2`). El JS del
   tema depende de esa estructura.
6. **No quitar `scroll-margin-top: 120px`** en `section[id], article[id]`: es lo que evita
   que el navbar fijo tape los títulos al navegar por anclas.
7. **Imágenes: `width`/`height` deben ser las dimensiones reales del archivo** y coincidir
   con el `aspect-ratio` inline. La regla `height: auto` para logos de Clients y
   testimonios existe para que el atributo `height` no deforme la imagen.
8. **Codificación:** UTF-8 sin BOM. `index.html` es LF-only; conservar ese line ending.
9. **No romper el footer minimal** (`footer.nc-footer`) ni su `padding-bottom: 104px` en
   ≤767 px: deja lugar para el botón flotante `#scrollToTop`.
10. **URLs relativas:** CSS, JS, imágenes y links del lightbox usan rutas relativas. Solo
    `og:image` y `og:url` son absolutos a propósito. No reintroducir URLs absolutas para
    assets; si un CSS del tema trae una `url()` absoluta, resolverla con un override en el
    bloque inline (ya se hizo con `marble.jpg`).
11. **Lo que se publica es `dist/`**, armado con `.\deploy.ps1` (Windows) o
    `./deploy.command` (macOS; mismos chequeos). Nunca subir la raíz del repo: expondría los
    `*.md` y `index.backup-audit.html`. `dist/` está gitignorado: no versionar su contenido.
    Si se agrega una guarda a uno de los dos scripts, replicarla en el otro.

## Verificación mínima antes de dar algo por terminado

```powershell
# 45 imágenes, todas desde opt/, ninguna apuntando al dominio remoto
(Select-String index.html -Pattern '<img\b').Count                  # 45
(Select-String index.html -Pattern '<img[^>]+src="https://').Count  # 0
(Select-String index.html -Pattern 'assets/images/opt/').Count      # 45

# los 20 targets de lightbox existen localmente (no debe imprimir nada)
$h = Get-Content -Raw index.html
$lb = [regex]::Matches($h, '<a\b[^>]*href="(?:https://nc-portfolio\.netlify\.app/)?assets/images/([^"?#]+)"') |
      ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
$lb | Where-Object { -not (Test-Path (Join-Path 'assets\images' $_)) }

# 0 referencias a assets por dominio; solo og:image/og:url quedan absolutos
(Select-String index.html -Pattern '(href|src)="https://nc-portfolio\.netlify\.app').Count  # 0
(Select-String index.html -Pattern 'content="https://nc-portfolio\.netlify\.app').Count     # 2
```

Y en el navegador (Chrome DevTools MCP o manual):

- 45 imágenes, **0 rotas** (`naturalWidth > 0`), 0 sin cargar.
- Consola sin errores.
- En 1281×800, las cajas medidas no cambian: logo 64×48, hero 230×520, tiles 389×242,
  case studies 358×400 o 564×400, logos 200×45, contacto 585×390, testimonios 74×74.
- Si se tocó algo del nav: hacer scroll y confirmar que el link activo se resalta.

## Seguro de editar

- El bloque `<style>` inline de `index.html` (capa de marca).
- Copy, metadatos y `alt`.
- Atributos de accesibilidad.

## Tocar con cuidado

- `assets/mobirise/css/mbr-additional.css` y `assets/theme/css/style.css`: son del tema.
  Cualquier override va en el bloque inline, nunca en esos archivos.
- `assets/formoid/formoid.min.js`.
- Estructura de las secciones (ver regla 5).

## Pendientes conocidos

- Validar el sitio desplegado (nav, formulario, footer) y después borrar
  `index.backup-audit.html`.
- Al mergear el PR #1, alinear `main` local (`git branch -f main origin/main`) y decidir si
  `v1.0.0` se recrea sobre el commit re-baseado y se pushea: hoy apunta a la historia previa
  al rebase y no está en el remoto.
- Los 20 "full size" de los lightbox están optimizados (tope 2560 px, ≈ 2.94 MB en total);
  los originales están archivados en un zip fuera del sitio.
- `disney-1.png` / `disney-2.png` se sirven a 642×760 y el layout pide 866×800: se ven
  levemente escaladas porque no hay un asset mayor.
- `.cs-details-box` tiene scroll interno de 360 px: incómodo en móvil, pendiente de rediseño.
