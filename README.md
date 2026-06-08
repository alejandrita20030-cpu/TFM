# TFG-Azure-WebApp

Despliegue automatizado de una aplicación web PHP en Azure mediante Terraform con monitorización y alertas.

## Arquitectura

| Recurso | Tipo | Descripción |
|---|---|---|
| App Service | Linux B1 | Hosting PHP 8.2 |
| MySQL Flexible Server | B_Standard_B1ms | Base de datos |
| Key Vault | Standard | Secretos (contraseña MySQL) |
| Managed Identity | User-assigned | Acceso seguro Key Vault → App |
| Application Insights | Workspace-based | Telemetría |
| Log Analytics | PerGB2018 | Logs centralizados |
| Action Group | Email | Notificaciones de alerta |
| Alertas métricas | CPU, HTTP5xx, RTime, MySQL | Monitorización |

## Pasos para desplegar

### 1. Instalar herramientas
```powershell
.\scripts\00-install-prereqs.ps1
# Cierra y vuelve a abrir el terminal
```

### 2. Login en Azure
```powershell
.\scripts\01-azure-login.ps1
```

### 3. Configurar variables
```powershell
Copy-Item terraform\terraform.tfvars.example terraform\terraform.tfvars
notepad terraform\terraform.tfvars   # Edita los valores
```

### 4. Desplegar infraestructura
```powershell
.\scripts\02-deploy-infra.ps1
```

### 5. Desplegar aplicación PHP
```powershell
.\scripts\03-deploy-app.ps1
```

### 6. (Opcional) Probar alertas
```powershell
.\scripts\04-test-alerta.ps1
```

### Destruir todo (cuando no se use)
```powershell
.\scripts\05-destroy.ps1
```

## Estructura del proyecto

```
TFG-Azure-WebApp/
├── app/                   # Aplicación PHP CRUD
│   ├── index.php
│   ├── crear.php
│   ├── editar.php
│   ├── borrar.php
│   ├── db.php
│   └── css/style.css
├── build/                 # app.zip generado al desplegar
├── docs/                  # Documentación del TFG
├── scripts/               # Scripts PowerShell
└── terraform/             # Infraestructura como código
    ├── main.tf            # Resource Group + Managed Identity
    ├── providers.tf       # AzureRM provider
    ├── variables.tf       # Variables de entrada
    ├── webapp.tf          # App Service + App Service Plan
    ├── database.tf        # MySQL Flexible Server
    ├── keyvault.tf        # Key Vault + secretos
    ├── monitoring.tf      # Application Insights + Log Analytics
    ├── alerts.tf          # Alertas métricas + Action Group
    └── outputs.tf         # URLs y nombres de recursos
```
