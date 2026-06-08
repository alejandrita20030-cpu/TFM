# Destruye TODA la infraestructura de Azure (evita costes)
Write-Host "=== DESTRUIR INFRAESTRUCTURA ===" -ForegroundColor Red
Write-Host "Esto eliminara TODOS los recursos de Azure del proyecto." -ForegroundColor Red

$confirm = Read-Host "Escribe DESTRUIR para confirmar"
if ($confirm -ne 'DESTRUIR') { Write-Host "Cancelado." -ForegroundColor Green; exit }

$tfDir = "$PSScriptRoot\..\terraform"
Set-Location $tfDir

terraform destroy -auto-approve

Write-Host ""
Write-Host "Infraestructura eliminada. No se generaran mas costes." -ForegroundColor Green
