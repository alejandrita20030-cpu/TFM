# Empaqueta y despliega la app PHP al App Service
Write-Host "=== Desplegando aplicacion PHP ===" -ForegroundColor Cyan

$tfDir     = "$PSScriptRoot\..\terraform"
$appDir    = (Resolve-Path "$PSScriptRoot\..\app").Path
$buildDir  = "$PSScriptRoot\..\build"

# Obtener nombre del App Service desde terraform output
Set-Location $tfDir
$appName = terraform output -raw app_service_name
$rgName  = terraform output -raw resource_group_name
$appUrl  = terraform output -raw app_url

Write-Host "App Service: $appName" -ForegroundColor Yellow
Write-Host "URL: $appUrl" -ForegroundColor Yellow

# Crear zip con separadores forward-slash (compatibles con Linux App Service)
Write-Host "Empaquetando app..." -ForegroundColor Yellow
if (-not (Test-Path $buildDir)) { New-Item -ItemType Directory -Path $buildDir | Out-Null }
$zipPath = (Join-Path (Resolve-Path $buildDir).Path "app.zip")
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$zip = [System.IO.Compression.ZipFile]::Open($zipPath, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    Get-ChildItem -Path $appDir -Recurse -File | ForEach-Object {
        $relativePath = $_.FullName.Substring($appDir.Length + 1).Replace('\', '/')
        Write-Host "  + $relativePath" -ForegroundColor DarkGray
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $zip, $_.FullName, $relativePath,
            [System.IO.Compression.CompressionLevel]::Optimal
        ) | Out-Null
    }
} finally {
    $zip.Dispose()
}
Write-Host "Zip creado: $zipPath" -ForegroundColor Green

# Configurar app settings para evitar build automatico
Write-Host "Configurando app settings..." -ForegroundColor Yellow
az webapp config appsettings set `
    --name $appName `
    --resource-group $rgName `
    --settings SCM_DO_BUILD_DURING_DEPLOYMENT=false WEBSITE_RUN_FROM_PACKAGE=0 `
    --output none

# Desplegar
Write-Host "Subiendo al App Service..." -ForegroundColor Yellow
az webapp deploy `
    --resource-group $rgName `
    --name $appName `
    --src-path $zipPath `
    --type zip `
    --async false

Write-Host ""
Write-Host "=== App desplegada ===" -ForegroundColor Green
Write-Host "URL: $appUrl" -ForegroundColor Cyan
Write-Host "Abriendo en el navegador..." -ForegroundColor Yellow
Start-Process $appUrl
