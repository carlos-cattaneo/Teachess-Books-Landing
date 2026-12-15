<#
.SYNOPSIS
  Cambia el dominio de publicación de UNA landing (ES, EN o PT) en todos sus archivos.

.DESCRIPTION
  Cada landing (carpeta <IDIOMA> del repositorio Teachess-Books-Landing) es un sitio independiente.
  Canonical, hreflang, Open Graph, JSON-LD, sitemap.xml, robots.txt y llms.txt necesitan URLs ABSOLUTAS.
  Este script reemplaza el dominio actual por el nuevo en todos esos archivos (.html, .xml, .txt).
  Los enlaces internos y las imágenes son relativos y no se tocan.

.EXAMPLE
  # Landing en español, pasando a un dominio propio (cuando exista)
  .\configurar-dominio.ps1 -Idioma ES -Nuevo "https://libro.ajedrezconpanno.com"

.EXAMPLE
  # Volver de un dominio propio a la dirección de GitHub Pages
  .\configurar-dominio.ps1 -Idioma ES -Nuevo "https://carlos-cattaneo.github.io/Teachess-Books-Landing" -Actual "https://libro.ajedrezconpanno.com"
#>
param(
  [Parameter(Mandatory = $true)][string]$Nuevo,
  [ValidateSet("ES", "EN", "PT")][string]$Idioma = "ES",
  [string]$Actual = "https://carlos-cattaneo.github.io/Teachess-Books-Landing",
  [string]$Carpeta = ""
)

# Por defecto: la carpeta del idioma en este repositorio (Herramientas está en la raíz)
if (-not $Carpeta) {
  $repo = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
  $Carpeta = Join-Path $repo $Idioma
}
if (-not (Test-Path $Carpeta)) { throw "No se encontró la carpeta de la landing: $Carpeta" }

$Nuevo = $Nuevo.TrimEnd('/')
$Actual = $Actual.TrimEnd('/')
if ($Nuevo -notmatch '^https://') { throw "El dominio nuevo debe empezar con https://" }

$utf8SinBom = New-Object System.Text.UTF8Encoding($false)
$archivos = Get-ChildItem -Path $Carpeta -Recurse -File -Include *.html, *.xml, *.txt
$total = 0
foreach ($a in $archivos) {
  $texto = [System.IO.File]::ReadAllText($a.FullName, $utf8SinBom)
  $n = ([regex]::Matches($texto, [regex]::Escape($Actual))).Count
  if ($n -gt 0) {
    [System.IO.File]::WriteAllText($a.FullName, $texto.Replace($Actual, $Nuevo), $utf8SinBom)
    "{0,4} reemplazos  {1}" -f $n, $a.FullName.Substring((Resolve-Path $Carpeta).Path.Length)
    $total += $n
  }
}
"Listo ($Idioma): $total reemplazos de '$Actual' por '$Nuevo'."
if ($total -eq 0) { "No se encontró '$Actual'. ¿Ya estaba cambiado? Usar -Actual con el dominio que tiene hoy." }
