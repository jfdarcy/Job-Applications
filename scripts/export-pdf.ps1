<#
.SYNOPSIS
  Export a Markdown resume to PDF using Pandoc.

.DESCRIPTION
  Tries LaTeX (xelatex/pdflatex) first for best typography.
  Falls back to Pandoc HTML + Microsoft Edge headless when LaTeX is not installed.

.EXAMPLE
  .\scripts\export-pdf.ps1

.EXAMPLE
  .\scripts\export-pdf.ps1 -InputFile applications\acme-ux-researcher\resume.md
#>
param(
  [string]$InputFile = "base-resume.md",
  [string]$OutputFile = ""
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$InputPath = Join-Path $Root $InputFile

if (-not (Test-Path $InputPath)) {
  throw "Input file not found: $InputPath"
}

if (-not $OutputFile) {
  $OutputFile = [System.IO.Path]::ChangeExtension($InputFile, ".pdf")
}
$OutputPath = Join-Path $Root $OutputFile
$OutputDir = Split-Path -Parent $OutputPath
if ($OutputDir -and -not (Test-Path $OutputDir)) {
  New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
}

$CssPath = Join-Path $Root "templates\resume.css"

function Test-PdfEngine {
  param([string]$Engine)
  return [bool](Get-Command $Engine -ErrorAction SilentlyContinue)
}

function Export-WithLatex {
  param([string]$Engine)

  $args = @(
    $InputPath,
    "-o", $OutputPath,
    "--pdf-engine=$Engine",
    "-V", "geometry:margin=0.75in",
    "-V", "fontsize=10.5pt",
    "-V", "documentclass=article",
    "-V", "colorlinks=true",
    "-V", "linkcolor=black",
    "-V", "urlcolor=black",
    "-M", "title-block=false"
  )

  if ($Engine -eq "xelatex") {
    $args += @("-V", "mainfont=Segoe UI")
  }

  & pandoc @args
}

function Export-WithEdge {
  # HTML is written to project root so the relative CSS path resolves correctly.
  $HtmlPath = Join-Path $Root ".tmp-export.html"
  $HtmlUri = "file:///" + ($HtmlPath -replace '\\', '/')
  $CssRelative = "templates/resume.css"

  $pandocArgs = @(
    $InputPath,
    "-o", $HtmlPath,
    "--standalone",
    "-M", "title-block=false",
    "--css", $CssRelative
  )

  & pandoc @pandocArgs

  $EdgePaths = @(
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
  )
  $Edge = $EdgePaths | Where-Object { Test-Path $_ } | Select-Object -First 1

  if (-not $Edge) {
    throw "No PDF engine found. Install MiKTeX (xelatex) or Microsoft Edge."
  }

  if (Test-Path $OutputPath) {
    Remove-Item $OutputPath -Force
  }

  & $Edge --headless --disable-gpu --no-pdf-header-footer --print-to-pdf="$OutputPath" $HtmlUri | Out-Null
  Start-Sleep -Seconds 2

  if (-not (Test-Path $OutputPath)) {
    throw "PDF generation failed via Edge headless."
  }

  Remove-Item $HtmlPath -Force -ErrorAction SilentlyContinue
}

Write-Host "Exporting: $InputFile -> $OutputFile"

if (Test-PdfEngine "xelatex") {
  Write-Host "Using xelatex"
  Export-WithLatex -Engine "xelatex"
}
elseif (Test-PdfEngine "pdflatex") {
  Write-Host "Using pdflatex"
  Export-WithLatex -Engine "pdflatex"
}
else {
  Write-Host "LaTeX not found; using Pandoc HTML + Edge headless"
  Export-WithEdge
}

Write-Host "Done: $OutputPath"
