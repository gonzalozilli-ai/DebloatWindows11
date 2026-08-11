<#
.SYNOPSIS
    Ejecuta el debloat de Windows de Chris Titus Tech (WinUtil) de forma 100% desatendida
    usando una configuración personalizada alojada en GitHub.
#>

# 1. Definir la URL de tu JSON en GitHub y la ruta local de destino
$urlJson = "https://raw.githubusercontent.com/gonzalozilli-ai/DebloatWindows11/refs/heads/main/DebloatWindows11.json"
$rutaLocalJson = "$env:TEMP\DebloatWindows11.json"

try {
    Write-Host "Descargando configuracion personalizada desde GitHub..." -ForegroundColor Cyan
    # Descargar el JSON
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $urlJson -OutFile $rutaLocalJson -UseBasicParsing -TimeoutSec 30
    
    if (Test-Path $rutaLocalJson) {
        Write-Host "Configuracion descargada con exito en: $rutaLocalJson" -ForegroundColor Green
        Write-Host "Ejecutando WinUtil de CTT en modo silencioso..." -ForegroundColor Cyan
        
        # Ejecutar WinUtil aplicando tu JSON
        & ([ScriptBlock]::Create((irm "https://christitus.com/win"))) -Config $rutaLocalJson
        
        Write-Host "Proceso finalizado correctamente." -ForegroundColor Green
    } else {
        Write-Error "No se pudo encontrar el archivo de configuracion descargado."
    }
}
catch {
    Write-Error "Ocurrio un error al ejecutar el script: $_"
}
finally {
    # Limpiar el archivo temporal
    if (Test-Path $rutaLocalJson) {
        Remove-Item -Path $rutaLocalJson -Force -ErrorAction SilentlyContinue
    }
}
