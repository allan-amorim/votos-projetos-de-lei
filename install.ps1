# Instala no celular (via adb) um APK ja compilado com build.ps1.
# Usa "adb install -r" diretamente (em vez de "flutter install"), que e' o
# mesmo caminho usado no projeto irmao auristica e nao tem apresentado os
# problemas de atualizacao de icone/conteudo que "flutter install" as vezes
# tem com alguns launchers Android.
#
# Uso (a partir de qualquer pasta):
#   powershell -ExecutionPolicy Bypass -File "C:\Users\allan_t3pbfg8\Documents\GitHub\votos-projetos-de-lei\install.ps1"
#
# Parametros opcionais:
#   -Release              Instala o APK de release (padrao e' debug - precisa ter sido gerado com build.ps1 -Release).
#   -DeviceId <id>         Instala em um dispositivo especifico. Descubra o id com: adb devices
#   -Clean                 Desinstala o app antes de instalar. Util quando o launcher do celular
#                           parece estar mostrando um icone/conteudo desatualizado (cache de icone).
#
# Exemplos:
#   .\install.ps1
#   .\install.ps1 -Release
#   .\install.ps1 -DeviceId ZF524PKZS8
#   .\install.ps1 -Clean

param(
    [switch]$Release,
    [string]$DeviceId = "ZF524PKZS8",  # Moto G34 5G
    [switch]$Clean
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$adb = "$env:LOCALAPPDATA\Android\sdk\platform-tools\adb.exe"
if (-not (Test-Path $adb)) { $adb = "adb" }

$modo = if ($Release) { "release" } else { "debug" }
$apk = Join-Path $PSScriptRoot "build\app\outputs\flutter-apk\app-$modo.apk"
$packageId = "com.radarcongresso.radar_congresso"

if (-not (Test-Path $apk)) {
    throw "APK nao encontrado em $apk - rode '.\build.ps1'$(if ($Release) { ' -Release' }) primeiro."
}

Write-Host "== Dispositivos conectados ==" -ForegroundColor Cyan
& $adb devices -l

if ($Clean) {
    Write-Host "== adb uninstall $packageId ($DeviceId) ==" -ForegroundColor Cyan
    & $adb -s $DeviceId uninstall $packageId
}

Write-Host "== adb install -r ($DeviceId) ==" -ForegroundColor Cyan
& $adb -s $DeviceId install -r $apk
if ($LASTEXITCODE -ne 0) {
    throw "Falha ao instalar no celular ($DeviceId). Verifique se esta conectado via USB, com depuracao autorizada (deve aparecer como 'device', nao 'unauthorized')."
}

Write-Host "== Confirmando instalacao ==" -ForegroundColor Cyan
& $adb -s $DeviceId shell dumpsys package $packageId | Select-String "versionName|versionCode|lastUpdateTime|firstInstallTime"

Write-Host "App instalado com sucesso no celular." -ForegroundColor Green
