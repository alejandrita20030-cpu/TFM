# Despliega la infraestructura con Terraform
Write-Host "=== Desplegando infraestructura con Terraform ===" -ForegroundColor Cyan

$tfDir = "$PSScriptRoot\..\terraform"
Set-Location $tfDir

Write-Host "1/3 terraform init..." -ForegroundColor Yellow
terraform init

Write-Host "2/3 terraform plan..." -ForegroundColor Yellow
terraform plan -out=tfplan

Write-Host ""
$confirm = Read-Host "¿Aplicar el plan? (s/n)"
if ($confirm -ne 's') { Write-Host "Cancelado." -ForegroundColor Red; exit }

Write-Host "3/3 terraform apply..." -ForegroundColor Yellow
terraform apply tfplan

Write-Host ""
Write-Host "=== Infraestructura desplegada ===" -ForegroundColor Green
terraform output

Write-Host ""
Write-Host "Siguiente: ejecuta scripts\03-deploy-app.ps1 para subir la aplicacion PHP" -ForegroundColor Cyan
