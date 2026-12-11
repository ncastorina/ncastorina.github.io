# Portfolio — Natalia Castorina

Portfolio one-page de **Natalia Castorina** (UX/UI & AI Product Designer), publicado en
<https://nc-portfolio.netlify.app>.

Es un sitio **estático**: un único `index.html` con el contenido y una capa de marca
(bloque `<style>` inline), más un tema Bootstrap 5.1 / Mobirise congelado en `assets/`.
No hay build, ni `package.json`, ni dependencias que instalar: se edita el HTML y se publica.

## Estructura

```
index.html                  Contenido + capa de marca (bloque <style> inline)
index.backup-audit.html     Snapshot previo a la auditoría (borrar al validar el deploy)
AUDIT-REPORT.md             Hallazgos de la auditoría y estado de remediación
.audit-ledger.md            Registro de decisiones con evidencia
AGENTS.md                   Reglas para quien (humano o IA) edite el repo
DESIGN.md                   Sistema visual: tokens, tipografía, componentes
deploy.ps1                  Arma dist\ (index.html + assets/) para publicar · Windows
deploy.command              Lo mismo para macOS/Linux: doble clic en el Finder o ./deploy.command
.gitignore                  Excluye dist/
.gitattributes              Fuerza LF en deploy.command
assets/
  bootstrap/ dropdown/ formoid/ smoothscroll/ socicon/ theme/ ytplayer/
  images/                   20 full-size optimizados de los lightbox + nana.png (og:image) + favicon.png + marble.jpg
  images/opt/               44 WebP que carga la página (1.94 MB)
```

## Ver en local

No requiere instalación. Conviene usar un servidor local (no `file://`) para que los
links del nav funcionen: son del tipo `/#ancla`, que anclan dentro de la misma página.

```bash
npx serve .
# o
python -m http.server 8080
```

Luego abrir <http://localhost:8080>.

> Todo el sitio usa rutas relativas: CSS, JS, imágenes y los links de "ver tamaño completo".
> Solo `og:image` y `og:url` conservan la URL absoluta, porque los crawlers de redes
> sociales necesitan el dominio completo.

## Repositorio

Código en <https://github.com/ncastorina/nc-portfolio> (privado, rama por defecto `main`).
Los cambios van en un branch y se integran con un Pull Request; no se commitea directo a
`main`.

> El repo usa **SHA-256** como formato de objetos (`git rev-parse --show-object-format` →
> `sha256`). Git no puede hacer fetch/push entre SHA-1 y SHA-256 (`mismatched algorithms`):
> requiere Git 2.29 o superior (probado con 2.56.1) y no se debe recrear el repo en SHA-1.

## Publicar

Netlify, arrastrando la carpeta **`dist/`** (Deploys → Drag and drop). Esa carpeta la arma
el script con solo lo publicable:

```powershell
.\deploy.ps1          # Windows
```

```bash
./deploy.command      # macOS / Linux (o doble clic en el Finder)
```

Los dos hacen lo mismo: copian `index.html` + `assets/` a `dist/`, validan que existan las
miniaturas y que ninguna imagen apunte al dominio remoto, y muestran el peso final.
`dist/` está en `.gitignore`: no se versiona, así que no hay una copia duplicada del sitio.

> No publiques la raíz del repo: además del sitio subiría los `*.md` y
> `index.backup-audit.html` (un duplicado indexable). Arrastrá siempre `dist/`.
>
> En macOS se ejecuta con el bash del sistema (3.2), no hace falta instalar nada. La primera
> vez, si el sistema no deja abrirlo, alcanza con `chmod +x deploy.command`; después queda
> como doble clic. El script termina dejando `dist/` seleccionado en el Finder.
>
> Si PowerShell bloquea el script por política de ejecución:
> `powershell -ExecutionPolicy Bypass -File .\deploy.ps1`

| Concepto | Valor |
|---|---|
| Peso de la carpeta publicada | ≈ 6.7 MB |
| Descarga inicial (imágenes + CSS/JS) | ≈ 2.38 MB |
| Imágenes de la página | 44 WebP · 1.94 MB |
| Imágenes "ver tamaño completo" | 20 optimizadas · 2.94 MB · solo al hacer clic |

## Estado

- Auditoría aplicada por completo (P0, accesibilidad, formulario, rendimiento, P2).
- CSS/JS, links de "ver tamaño completo" y el fondo de Experience usan rutas **relativas**:
  el sitio ya no depende del dominio para renderizar. `marble.jpg` se sirvió local.
- Imágenes optimizadas: **44.3 MB → 1.94 MB** (-96 %), sin cambios de layout.
- Full-size de los lightbox: **19.85 MB → 2.94 MB** (-85 %), con tope de 2560 px.
- Carpeta reducida de 75.2 MB a ≈ 6.7 MB (se archivaron fuera del sitio los masters
  originales, los full-size originales y el proyecto Mobirise).
- Único pendiente bloqueado: validar el sitio desplegado y, después, borrar
  `index.backup-audit.html`.

## Documentación

| Archivo | Para qué |
|---|---|
| `AUDIT-REPORT.md` | Qué se encontró y qué se corrigió (histórico) |
| `.audit-ledger.md` | Decisiones y evidencia de cada fase (histórico) |
| `AGENTS.md` | Reglas operativas y verificación antes de dar algo por hecho |
| `DESIGN.md` | Cómo se ve y por qué: tokens y patrones visuales |

## Mobirise

El sitio se generó con Mobirise, pero **Mobirise está retirado**: no se reabre el proyecto
ni se regenera el sitio. Todos los cambios se hacen a mano sobre `index.html` y su bloque
`<style>`.
