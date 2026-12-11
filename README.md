# Portfolio — Natalia Castorina

Portfolio one-page de **Natalia Castorina** (UX/UI & AI Product Designer), publicado en
<https://ncastorina.github.io>.

Es un sitio **estático**: un único `index.html` con el contenido y una capa de marca
(bloque `<style>` inline), más un tema Bootstrap 5.1 / Mobirise congelado en `assets/`.
No hay build, ni `package.json`, ni dependencias que instalar: se edita el HTML y se publica.

## Estructura

```
index.html                  Contenido + capa de marca (bloque <style> inline)
AUDIT-REPORT.md             Hallazgos de la auditoría y estado de remediación
.audit-ledger.md            Registro de decisiones con evidencia
AGENTS.md                   Reglas para quien (humano o IA) edite el repo
DESIGN.md                   Sistema visual: tokens, tipografía, componentes
.github/workflows/pages.yml Publica index.html + assets/ en GitHub Pages
.gitignore                  Excluye los archivos que deja macOS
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

Código en <https://github.com/ncastorina/ncastorina.github.io> (**público**, rama por defecto
`main`). Los cambios van en un branch y se integran con un Pull Request; no se commitea
directo a `main`, porque **cada push a `main` publica el sitio**.

> El repo usa **SHA-256** como formato de objetos (`git rev-parse --show-object-format` →
> `sha256`). Git no puede hacer fetch/push entre SHA-1 y SHA-256 (`mismatched algorithms`):
> requiere Git 2.29 o superior (probado con 2.56.1) y no se debe recrear el repo en SHA-1.

## Publicar

El sitio vive en **GitHub Pages**: <https://ncastorina.github.io>. Se publica solo, en cada
push a `main`, con `.github/workflows/pages.yml`. El workflow:

1. **valida** que exista `assets/images/opt/`, que ninguna `<img>` apunte a un dominio, que
   cada imagen referenciada tenga su archivo y que `index.html` sea LF-only;
2. arma un artefacto con **solo `index.html` + `assets/`** y lo publica.

No hay carpeta `dist/` ni drag and drop: alcanza con mergear el Pull Request.

> **Configuración inicial, una sola vez:** en **Settings → Pages → Source** hay que elegir
> **GitHub Actions**. Ese cambio requiere permiso de **admin** sobre el repo: una cuenta con
> solo `push` (como la que firma los commits) recibe `404` al intentarlo por API y no ve la
> opción en Settings. Si la fuente queda en "Deploy from a branch", el build legacy se sigue
> disparando en cada push y compite con el deploy del workflow (y publica los `.md`): recién
> con la fuente en GitHub Actions queda un solo publicador. Los `.md` del
repo no llegan al sitio, aunque el repo sea público: no se copian al artefacto.

> Si el workflow falla, el sitio sigue sirviendo la última versión publicada (no se cae).
> Los errores se ven en la pestaña Actions del repo.
>
> El sitio viejo de Netlify (`nc-portfolio.netlify.app`) sigue en pie con el mismo
> contenido: para no duplicar, conviene borrarlo desde el panel de Netlify.

| Concepto | Valor |
|---|---|
| Peso del sitio publicado | ≈ 6.5 MB |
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
- Publicado en GitHub Pages desde `main`: no hay deploy manual ni carpeta `dist/`. El
  snapshot previo a la auditoría (`index.backup-audit.html`) se borró: sigue recuperable
  del historial de git.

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
