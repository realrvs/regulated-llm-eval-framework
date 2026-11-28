# upload-pypi.ps1
# Usage: .\upload-pypi.ps1

$ErrorActionPreference = "Stop"

if (-not (Test-Path "dist")) {
    Write-Error "dist/ directory not found. Run 'python -m build' first."
    exit 1
}

$files = Get-ChildItem -Path "dist" -File
if ($files.Count -eq 0) {
    Write-Error "No files in dist/. Build the package first."
    exit 1
}

Write-Host "Files to upload:" -ForegroundColor Cyan
$files | ForEach-Object { Write-Host "  $($_.Name)" }

$token = Read-Host -Prompt "Enter PyPI API token (pypi-YOURTOKEN)"

if (-not $token) {
    Write-Error "Token is required."
    exit 1
}

Write-Host "Uploading to PyPI..." -ForegroundColor Yellow
twine upload -u __token__ -p $token dist/*

Write-Host "Done." -ForegroundColor Green
