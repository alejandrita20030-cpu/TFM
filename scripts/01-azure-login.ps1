# Login en Azure y seleccion de suscripcion
Write-Host "=== Login en Azure ===" -ForegroundColor Cyan

az login

Write-Host ""
Write-Host "Suscripciones disponibles:" -ForegroundColor Yellow
az account list --output table

Write-Host ""
$subId = Read-Host "Pega el Subscription ID de 'Azure for Students' que quieres usar"
az account set --subscription $subId

Write-Host ""
Write-Host "Suscripcion activa:" -ForegroundColor Green
az account show --output table

Write-Host ""
Write-Host "Siguiente paso: copia terraform\terraform.tfvars.example como terraform\terraform.tfvars" -ForegroundColor Cyan
Write-Host "y edita los valores. Luego ejecuta: scripts\02-deploy-infra.ps1" -ForegroundColor Cyan
