# Arma dist\ con lo unico que se publica: index.html + assets\.
# No es un build: copia y valida. Uso:  .\deploy.ps1
# Ver README.md > Publicar.
#
# El script se mantiene en ASCII puro a proposito: asi se comporta igual en
# PowerShell 7 como en Windows PowerShell 5.1 (que lee UTF-8 sin BOM como ANSI).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$root   = $PSScriptRoot
$index  = Join-Path $root 'index.html'
$assets = Join-Path $root 'assets'
$dist   = Join-Path $root 'dist'

# --- Guardas: si algo falta, fallar antes de tocar dist ---------------------
if (-not (Test-Path -LiteralPath $index)) {
    throw "No se encontro index.html en $root"
}
if (-not (Test-Path -LiteralPath (Join-Path $assets 'images\opt'))) {
    throw 'Falta assets\images\opt\: las miniaturas darian 404. No se arma dist\.'
}

$html = Get-Content -Raw -LiteralPath $index
if ($html -match '<img[^>]+src="https://') {
    throw 'Hay <img src="https://...">. Las imagenes deben apuntar a assets/images/opt/.'
}
$imgCount = [regex]::Matches($html, '<img\b').Count

# --- Copiar -----------------------------------------------------------------
if (Test-Path -LiteralPath $dist) {
    Remove-Item -LiteralPath $dist -Recurse -Force
}
New-Item -ItemType Directory -Path $dist -Force | Out-Null

Copy-Item -LiteralPath $index  -Destination $dist
Copy-Item -LiteralPath $assets -Destination $dist -Recurse

# --- Resumen ----------------------------------------------------------------
$files = @(Get-ChildItem -LiteralPath $dist -Recurse -File)
$bytes = ($files | Measure-Object -Property Length -Sum).Sum
$mb    = [math]::Round($bytes / 1MB, 2)

Write-Host ''
Write-Host 'dist\ listo para arrastrar en Netlify (Deploys > Drag and drop):' -ForegroundColor Green
Write-Host ('  ruta      {0}' -f $dist)
Write-Host ('  archivos  {0}' -f $files.Count)
Write-Host ('  peso      {0} MB' -f $mb)
Write-Host ('  <img>     {0}' -f $imgCount)
Write-Host ''
Write-Host 'No incluye los .md ni index.backup-audit.html.' -ForegroundColor DarkGray
