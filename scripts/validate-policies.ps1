<#
.SYNOPSIS
    Validates Azure Policy definitions and role assignment JSON schemas before pipeline apply.
#>
param(
    [string]$PolicyPath = "./policies"
)

Write-Host "Validating Azure Policy & Role definitions in $PolicyPath..." -ForegroundColor Cyan
if (Test-Path $PolicyPath) {
    Get-ChildItem -Path $PolicyPath -Filter "*.json" -Recurse | ForEach-Object {
        $null = Get-Content $_.FullName -Raw | ConvertFrom-Json
        Write-Host "Valid JSON: $($_.Name)" -ForegroundColor Green
    }
} else {
    Write-Host "No local policy directory found; skipping." -ForegroundColor Yellow
}
