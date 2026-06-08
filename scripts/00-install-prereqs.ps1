# Instala Azure CLI y Terraform via winget
Write-Host "=== Instalando prerequisitos ===" -ForegroundColor Cyan

# Azure CLI
if (-not (Get-Command az -ErrorAction SilentlyContinue)) {
    Write-Host "Instalando Azure CLI..." -ForegroundColor Yellow
    winget install --id Microsoft.AzureCLI -e --silent
} else {
    Write-Host "Azure CLI ya instalado: $(az version --query '\"azure-cli\"' -o tsv)" -ForegroundColor Green
}

# Terraform
if (-not (Get-Command terraform -ErrorAction SilentlyContinue)) {
    Write-Host "Instalando Terraform..." -ForegroundColor Yellow
    winget install --id Hashicorp.Terraform -e --silent
} else {
    Write-Host "Terraform ya instalado: $(terraform version -json | ConvertFrom-Json | Select-Object -ExpandProperty terraform_version)" -ForegroundColor Green
}

Write-Host ""
Write-Host "IMPORTANTE: Cierra y vuelve a abrir el terminal para que los cambios surtan efecto." -ForegroundColor Yellow
Write-Host "Despues ejecuta: scripts\01-azure-login.ps1" -ForegroundColor Cyan
