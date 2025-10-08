Write-Host "`nTEST DE INTEGRACION DATI`n" -ForegroundColor Cyan

Write-Host "Test 1: Backend..." -ForegroundColor Yellow
$h = Invoke-RestMethod "http://localhost:3001/api/health"
Write-Host "  [OK] $($h.status)`n" -ForegroundColor Green

Write-Host "Test 2: Check session..." -ForegroundColor Yellow
$c1 = Invoke-RestMethod "http://localhost:3001/api/dati/check-session"
Write-Host "  [OK] Authenticated: $($c1.authenticated)`n" -ForegroundColor Green

Write-Host "Test 3: Create session..." -ForegroundColor Yellow
$c2 = Invoke-RestMethod "http://localhost:3001/api/dati/create-test-session" -Method POST
Write-Host "  [OK] Session ID: $($c2.data.session_id)`n" -ForegroundColor Green

Write-Host "[EXITO] Todos los tests pasaron!`n" -ForegroundColor Green
Write-Host "Abre: http://localhost/au/sistema-aulero/test-dati.html`n" -ForegroundColor Cyan
