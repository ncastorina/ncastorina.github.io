#!/usr/bin/env bash
# Arma dist/ con lo unico que se publica: index.html + assets/.
# No es un build: copia y valida. Uso:  ./deploy.command  (o doble clic en Finder)
# Ver README.md > Publicar.
#
# Pensado para macOS (bash 3.2, el que viene con el sistema): no usa nada de bash 4.
# Se mantiene en ASCII puro y en LF a proposito: con CRLF el shebang falla con
# "bad interpreter: /usr/bin/env: bad interpreter".

set -euo pipefail

cd "$(dirname "$0")"

index="index.html"
assets="assets"
dist="dist"

say() { printf '%s\n' "$*"; }

die() {
    printf '\nERROR: %s\n' "$*" >&2
    if [ -t 0 ]; then
        printf '\nEnter para cerrar...'
        read -r _ || true
    fi
    exit 1
}

# --- Guardas: si algo falta, fallar antes de tocar dist ---------------------
[ -f "$index" ] || die "No se encontro index.html en $(pwd)"

[ -d "$assets/images/opt" ] || \
    die "Falta assets/images/opt/: las miniaturas darian 404. No se arma dist/."

[ -n "$(find "$assets/images/opt" -maxdepth 1 -name '*.webp' -print -quit)" ] || \
    die "assets/images/opt/ no tiene ningun .webp. No se arma dist/."

if grep -Eq '<img[^>]+src="https://' "$index"; then
    die 'Hay <img src="https://...">. Las imagenes deben apuntar a assets/images/opt/.'
fi

# tr: hay un <img> con el tag partido en dos lineas; se unen para contarlo igual
# que deploy.ps1 (que evalua el HTML completo).
img_count=$(tr '\n' ' ' < "$index" | grep -oE '<img([[:space:]>])' | wc -l | tr -d ' ')

# --- Copiar -----------------------------------------------------------------
rm -rf "$dist"
mkdir -p "$dist"

cp "$index" "$dist/"
cp -R "$assets" "$dist/"

# macOS: si el repo se copio desde un disco externo o un zip, se cuelan estos.
find "$dist" -type f -name '.DS_Store' -delete 2>/dev/null || true

# --- Resumen ----------------------------------------------------------------
files=$(find "$dist" -type f | wc -l | tr -d ' ')
bytes=$(find "$dist" -type f -print0 | xargs -0 wc -c | tail -1 | awk '{ print $1 }')
mb=$(awk -v b="$bytes" 'BEGIN { printf "%.2f", b / 1048576 }')

printf '\n'
say 'dist/ listo para arrastrar en Netlify (Deploys > Drag and drop):'
printf '  ruta      %s\n' "$(pwd)/$dist"
printf '  archivos  %s\n' "$files"
printf '  peso      %s MB\n' "$mb"
printf '  <img>     %s\n' "$img_count"
printf '\n'
say 'No incluye los .md ni index.backup-audit.html.'

# En Finder, doble clic: seleccionar dist/ en el Finder para arrastrarlo.
if command -v open >/dev/null 2>&1; then
    open -R "$dist" >/dev/null 2>&1 || true
fi

if [ -t 0 ]; then
    printf '\nEnter para cerrar...'
    read -r _ || true
fi
