# Genera carga para disparar alertas de CPU/HTTP
Write-Host "=== Test de alertas ===" -ForegroundColor Cyan

$tfDir = "$PSScriptRoot\..\terraform"
Set-Location $tfDir
$appUrl = terraform output -raw app_url

Write-Host "Enviando 50 peticiones a $appUrl para generar carga..." -ForegroundColor Yellow
1..50 | ForEach-Object {
    try {
        $r = Invoke-WebRequest -Uri $appUrl -UseBasicParsing -TimeoutSec 5
        Write-Host "  [$_] Status: $($r.StatusCode)" -ForegroundColor Gray
    } catch {
        Write-Host "  [$_] Error: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Peticiones enviadas. Revisa el email de alertas en ~5-10 min." -ForegroundColor Green
Write-Host "Tambien puedes ver las metricas en Azure Portal -> $($terraform output -raw resource_group_name)" -ForegroundColor Cyan
