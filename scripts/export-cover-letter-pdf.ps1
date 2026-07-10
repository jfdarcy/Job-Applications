<#
.SYNOPSIS
  Export a Markdown cover letter to PDF using Pandoc.

.DESCRIPTION
  Exports only the submission content from cover-letter.md (header + body).
  Skips the internal H1 title and any content after the closing horizontal rule.
  Requirement mapping lives in cover-letter-requirement-mapping.md (not exported).

.EXAMPLE
  .\scripts\export-cover-letter-pdf.ps1 -InputFile applications\acme-ux-researcher\cover-letter.md
#>
param(
  [string]$InputFile = "",
  [string]$OutputFile = ""
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot

if (-not $InputFile) {
  throw "Specify -InputFile applications\{company}-{role}\cover-letter.md"
}

$InputPath = Join-Path $Root $InputFile

if (-not (Test-Path $InputPath)) {
  throw "Input file not found: $InputPath"
}

if (-not $OutputFile) {
  $OutputFile = [System.IO.Path]::ChangeExtension($InputFile, ".pdf")
}
$OutputPath = Join-Path $Root $OutputFile

function Get-CoverLetterExport {
  param([string]$Path)

  $lines = Get-Content $Path -Encoding UTF8
  $header = @()
  $body = @()
  $state = 'beforeFirstRule'

  foreach ($line in $lines) {
    if ($line -match '^##\s+') { break }

    if ($line -match '^#\s+') { continue }

    if ($line -eq '---') {
      if ($state -eq 'beforeFirstRule') {
        $state = 'body'
        continue
      }
      if ($state -eq 'body') { break }
    }

    if ($state -eq 'beforeFirstRule') {
      if ($line.Trim() -ne '') {
        $header += $line
      }
    }
    elseif ($state -eq 'body') {
      $body += $line
    }
  }

  $export = $header + @('') + $body
  while ($export.Count -gt 0 -and $export[-1].Trim() -eq '') {
    $export = $export[0..($export.Count - 2)]
  }

  # Render name as markdown H1 so Pandoc encodes UTF-8 correctly (never via --metadata title)
  if ($export.Count -gt 0 -and $export[0].Trim() -ne '') {
    $export[0] = "# $($export[0].Trim())"
  }

  return @{
    Lines = $export
  }
}

function Test-PdfEngine {
  param([string]$Engine)
  return [bool](Get-Command $Engine -ErrorAction SilentlyContinue)
}

$export = Get-CoverLetterExport -Path $InputPath
$TempMd = Join-Path $Root ".tmp-cover-letter-export.md"
$export.Lines | Set-Content -Path $TempMd -Encoding UTF8

function Export-WithLatex {
  param([string]$Engine)

  $args = @(
    $TempMd,
    "-o", $OutputPath,
    "--pdf-engine=$Engine",
    "-V", "geometry:margin=1in",
    "-V", "fontsize=11pt",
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
  $HtmlPath = Join-Path $Root ".tmp-cover-letter-export.html"
  $HtmlUri = "file:///" + ($HtmlPath -replace '\\', '/')
  $CssRelative = "templates/cover-letter.css"

  $pandocArgs = @(
    $TempMd,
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

Remove-Item $TempMd -Force -ErrorAction SilentlyContinue
Write-Host "Done: $OutputPath"
