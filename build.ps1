# Compila o app Radar do Congresso (gera o APK, nao instala em nenhum celular).
#
# Uso (a partir de qualquer pasta):
#   powershell -ExecutionPolicy Bypass -File "C:\Users\allan_t3pbfg8\Documents\GitHub\votos-projetos-de-lei\build.ps1"
#
# Parametros opcionais:
#   -Release    Compila em modo release (padrao e' debug, mais rapido para testar).
#
# Exemplos:
#   .\build.ps1
#   .\build.ps1 -Release

param(
    [switch]$Release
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
$modo = if ($Release) { "release" } else { "debug" }

Write-Host "== flutter pub get ==" -ForegroundColor Cyan
& $flutter pub get
if ($LASTEXITCODE -ne 0) { throw "Falha em 'flutter pub get'." }

Write-Host "== flutter analyze ==" -ForegroundColor Cyan
& $flutter analyze
if ($LASTEXITCODE -ne 0) { throw "'flutter analyze' encontrou problemas. Corrija antes de compilar." }

Write-Host "== flutter build apk ($modo) ==" -ForegroundColor Cyan
if ($Release) {
    & $flutter build apk --release
} else {
    & $flutter build apk --debug
}
if ($LASTEXITCODE -ne 0) { throw "Falha ao compilar o APK." }

$apk = Join-Path $PSScriptRoot "build\app\outputs\flutter-apk\app-$modo.apk"
$item = Get-Item $apk
Write-Host "APK gerado em: $apk" -ForegroundColor Green
Write-Host "Tamanho: $([Math]::Round($item.Length / 1MB, 1)) MB | Modificado: $($item.LastWriteTime)" -ForegroundColor Green
