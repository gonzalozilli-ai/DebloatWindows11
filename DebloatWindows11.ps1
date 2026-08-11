# 1. Definir rutas y URL de GitHub
$urlJson = "https://raw.githubusercontent.com/TuUsuario/TuRepositorio/main/mis_tweaks.json"
$rutaLocalJson = "$env:TEMP\mis_tweaks.json"

# 2. Descargar el archivo JSON desde GitHub
Invoke-WebRequest -Uri $urlJson -OutFile $rutaLocalJson -UseBasicParsing

# 3. Ejecutar el script de CTT aplicando tu JSON descargado
& ([ScriptBlock]::Create((irm "https://christitus.com/win"))) -Config $rutaLocalJson

# 4. (Opcional) Limpiar el archivo temporal
Remove-Item -Path $rutaLocalJson -Force -ErrorAction SilentlyContinue