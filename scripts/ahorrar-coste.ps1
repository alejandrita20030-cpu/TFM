# Para el MySQL flexible server cuando no se usa (ahorra ~$12/mes)
Write-Host "=== Gestion de costes ===" -ForegroundColor Cyan

$tfDir = "$PSScriptRoot\..\terraform"
Set-Location $tfDir
$rgName     = terraform output -raw resource_group_name
$mysqlName  = "mysql-tfgweb-dev-$(terraform output -raw resource_group_name | Select-String -Pattern '(\w{4})$' | ForEach-Object { $_.Matches[0].Groups[1].Value })"

Write-Host "1) Parar MySQL (ahorra costes)"
Write-Host "2) Arrancar MySQL"
Write-Host "3) Ver estado actual"
$opt = Read-Host "Opcion"

switch ($opt) {
    '1' {
        az mysql flexible-server stop --resource-group $rgName --name (az mysql flexible-server list --resource-group $rgName --query "[0].name" -o tsv)
        Write-Host "MySQL parado." -ForegroundColor Green
    }
    '2' {
        az mysql flexible-server start --resource-group $rgName --name (az mysql flexible-server list --resource-group $rgName --query "[0].name" -o tsv)
        Write-Host "MySQL arrancado." -ForegroundColor Green
    }
    '3' {
        az mysql flexible-server list --resource-group $rgName --query "[].{name:name, state:state}" -o table
    }
    default { Write-Host "Opcion no valida" -ForegroundColor Red }
}
