# Portfolio — Natalia Castorina

Portfolio one-page de **Natalia Castorina** (UX/UI & AI Product Designer), publicado en
<https://ncastorina.github.io/>.

Es un sitio **estático**: un único `index.html` con el contenido y una capa de marca
(bloque `<style>` inline), más un tema Bootstrap 5.1 / Mobirise congelado en `assets/`.
No hay build, ni `package.json`, ni dependencias que instalar: se edita el HTML y se publica.

## Estructura

```
index.html                  Contenido + capa de marca (bloque <style> inline)
assets/
  bootstrap/ dropdown/ formoid/ smoothscroll/ socicon/ theme/ ytplayer/
  images/                   20 full-size optimizados de los lightbox + nana.png (og:image) + favicon.png + marble.jpg
  images/opt/               44 WebP que carga la página (1.94 MB)
README.md                   Este archivo
DESIGN.md                   Sistema visual: tokens, tipografía, componentes
AGENTS.md                   Reglas para quien (humano o IA) edite el repo
docs/audit/
  AUDIT-REPORT.md           Hallazgos de la auditoría y estado de remediación (histórico)
  .audit-ledger.md          Registro de decisiones con evidencia (histórico)
.gitignore                  Excluye restos de deploys manuales viejos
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

Código en <https://github.com/ncastorina/ncastorina.github.io> (público, rama por defecto
`main`). Los cambios van en un branch y se integran con un Pull Request; no se commitea
directo a `main`.

> El repo usa **SHA-256** como formato de objetos (`git rev-parse --show-object-format` →
> `sha256`). Git no puede hacer fetch/push entre SHA-1 y SHA-256 (`mismatched algorithms`):
> requiere Git 2.29 o superior (probado con 2.56.1) y no se debe recrear el repo en SHA-1.

## Publicar

GitHub Pages publica **la raíz de `main`** automáticamente en cada push: no hay build,
ni carpeta `dist/`, ni paso manual. Alcanza con mergear el Pull Request.

> Como Pages sirve toda la raíz, **todo lo que esté en el root es público** en el dominio
> (incluidos este README y los `.md` de documentación). No agregar borradores, duplicados
> del sitio ni archivos con datos que no deban publicarse.
>
> Si en el futuro se quiere publicar solo `index.html` + `assets/`, la vía es un workflow
> de GitHub Actions que arme un artefacto (`actions/deploy-pages`); requiere cambiar
> **Settings → Pages → Source** a "GitHub Actions".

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
- Snapshot previo a la auditoría eliminado: sigue recuperable del historial de git.

## Documentación

| Archivo | Para qué |
|---|---|
| `docs/audit/AUDIT-REPORT.md` | Qué se encontró y qué se corrigió (histórico) |
| `docs/audit/.audit-ledger.md` | Decisiones y evidencia de cada fase (histórico) |
| `AGENTS.md` | Reglas operativas y verificación antes de dar algo por hecho |
| `DESIGN.md` | Cómo se ve y por qué: tokens y patrones visuales |

## Mobirise

El sitio se generó con Mobirise, pero **Mobirise está retirado**: no se reabre el proyecto
ni se regenera el sitio. Todos los cambios se hacen a mano sobre `index.html` y su bloque
`<style>`.
