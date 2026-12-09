param(
    [string]$InputHtml,
    [string]$OutputPdf,
    [switch]$All
)

$ErrorActionPreference = "Stop"

$BrowserPath = @(
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Microsoft\Edge\Application\msedge.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $BrowserPath) {
    throw "Chrome or Edge executable not found."
}

function Convert-HtmlToPdf {
    param(
        [string]$HtmlPath,
        [string]$PdfPath
    )
    $resolvedHtml = (Resolve-Path $HtmlPath).Path
    if (-not $PdfPath) {
        $PdfPath = [System.IO.Path]::ChangeExtension($resolvedHtml, ".pdf")
    } else {
        $pdfDir = Split-Path -Parent $PdfPath
        if ($pdfDir -and -not (Test-Path $pdfDir)) {
            New-Item -ItemType Directory -Path $pdfDir -Force | Out-Null
        }
        $PdfPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($PdfPath)
    }

    $fileUri = ([System.Uri]$resolvedHtml).AbsoluteUri
    Write-Host "Building $PdfPath from $resolvedHtml..."
    $args = @(
        "--headless=new",
        "--disable-gpu",
        "--no-pdf-header-footer",
        "--print-to-pdf=`"$PdfPath`"",
        "`"$fileUri`""
    )
    $proc = Start-Process -FilePath $BrowserPath -ArgumentList $args -Wait -NoNewWindow -PassThru
    if ($proc.ExitCode -ne 0 -or -not (Test-Path $PdfPath)) {
        throw "Failed to generate PDF (exit code $($proc.ExitCode)): $PdfPath"
    }
    Write-Host "Generated: $PdfPath"
}

if ($All) {
    $root = $PSScriptRoot
    $htmlFiles = Get-ChildItem -Path (Join-Path $root "variants"), (Join-Path $root "applications") -Filter "*.html" -Recurse -ErrorAction SilentlyContinue
    foreach ($file in $htmlFiles) {
        Convert-HtmlToPdf -HtmlPath $file.FullName
    }
} elseif ($InputHtml) {
    Convert-HtmlToPdf -HtmlPath $InputHtml -PdfPath $OutputPdf
} else {
    Write-Host "Usage:"
    Write-Host "  .\build-pdf.ps1 -All"
    Write-Host "  .\build-pdf.ps1 -InputHtml variants\senior\cv.html"
    Write-Host "  .\build-pdf.ps1 -InputHtml applications\company-a\cv.html -OutputPdf applications\company-a\CV_Truong_Anh_Phuong.pdf"
}
