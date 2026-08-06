# Compila o app Radar do Congresso e instala no celular Android conectado via USB
# (com depuracao USB habilitada e autorizada).
#
# Uso (a partir de qualquer pasta):
#   powershell -ExecutionPolicy Bypass -File "C:\Users\allan_t3pbfg8\Documents\GitHub\votos-projetos-de-lei\build_and_install.ps1"
#
# Parametros opcionais:
#   -Release              Compila em modo release (padrao e' debug, mais rapido para testar).
#   -DeviceId <id>         Instala em um dispositivo especifico (util com mais de um conectado).
#                          Descubra o id com: adb devices
#
# Exemplos:
#   .\build_and_install.ps1
#   .\build_and_install.ps1 -Release
#   .\build_and_install.ps1 -DeviceId ZF524PKZS8

param(
    [switch]$Release,
    [string]$DeviceId
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

function Get-FlutterCommand {
    $cmd = Get-Command flutter -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }

    $fallback = "$env:USERPROFILE\flutter\3.29.2\bin\flutter.bat"
    if (Test-Path $fallback) { return $fallback }

    throw "Flutter nao encontrado no PATH nem em '$fallback'. Instale o Flutter ou ajuste o caminho neste script."
}

$flutter = Get-FlutterCommand

Write-Host "== flutter pub get ==" -ForegroundColor Cyan
& $flutter pub get
if ($LASTEXITCODE -ne 0) { throw "Falha em 'flutter pub get'." }

Write-Host "== Dispositivos conectados ==" -ForegroundColor Cyan
& $flutter devices

$installArgs = @("install")
$installArgs += if ($Release) { "--release" } else { "--debug" }
if ($DeviceId) { $installArgs += @("-d", $DeviceId) }

$modo = if ($Release) { "release" } else { "debug" }
Write-Host "== flutter install ($modo) ==" -ForegroundColor Cyan
& $flutter @installArgs
if ($LASTEXITCODE -ne 0) {
    throw "Falha ao compilar/instalar o app. Verifique se o celular esta conectado, com depuracao USB habilitada e autorizada (deve aparecer em 'adb devices' como 'device', nao 'unauthorized')."
}

Write-Host "App instalado com sucesso no celular." -ForegroundColor Green
