# Script para iniciar el servidor backend
Write-Host "Iniciando servidor backend..." -ForegroundColor Cyan
Write-Host "Directorio: $(Get-Location)" -ForegroundColor Yellow

$env:NODE_ENV = 'development'

Write-Host "NODE_ENV: $env:NODE_ENV" -ForegroundColor Green
Write-Host ""

node server.js
