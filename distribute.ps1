# Compila a versao release e distribui via Firebase App Distribution (grupo Amoreiros).
# Sempre recompila antes de subir, para nunca distribuir um APK desatualizado.
# Uso (a partir de qualquer pasta):
#   powershell -ExecutionPolicy Bypass -File "C:\Users\allan_t3pbfg8\Documents\GitHub\votos-projetos-de-lei\distribute.ps1"

$ErrorActionPreference = "Stop"

$apk = Join-Path $PSScriptRoot "build\app\outputs\flutter-apk\app-release.apk"
$firebaseAppId = "1:846308109017:android:f020052a2727d6a677acc8"
$firebaseGroup = "amoreiros"

Set-Location $PSScriptRoot

function Get-FlutterCommand {
    $cmd = Get-Command flutter -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }

    $fallback = "$env:USERPROFILE\flutter\3.29.2\bin\flutter.bat"
    if (Test-Path $fallback) { return $fallback }

    throw "Flutter nao encontrado no PATH nem em '$fallback'. Instale o Flutter ou ajuste o caminho neste script."
}

$flutter = Get-FlutterCommand

Write-Host "== flutter build apk --release ==" -ForegroundColor Cyan
& $flutter build apk --release
if ($LASTEXITCODE -ne 0) { throw "Falha ao compilar o APK release." }

if (-not (Test-Path $apk)) {
    throw "APK nao encontrado em $apk apos o build."
}

Write-Host "== firebase appdistribution:distribute (grupo $firebaseGroup) ==" -ForegroundColor Cyan
& firebase appdistribution:distribute $apk --app $firebaseAppId --groups $firebaseGroup --release-notes "build $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
if ($LASTEXITCODE -ne 0) {
    throw "Falha ao distribuir via Firebase App Distribution."
}

Write-Host "Concluido." -ForegroundColor Green
