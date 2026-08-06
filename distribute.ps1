# Distribui um APK ja compilado via Firebase App Distribution (grupo Amoreiros),
# sem rodar analyze/build/install. Use depois de "flutter build apk --release".
# Uso (a partir de qualquer pasta):
#   powershell -ExecutionPolicy Bypass -File "C:\Users\allan_t3pbfg8\Documents\GitHub\votos-projetos-de-lei\distribute.ps1"

$ErrorActionPreference = "Stop"

$apk = Join-Path $PSScriptRoot "build\app\outputs\flutter-apk\app-release.apk"
$firebaseAppId = "1:846308109017:android:f020052a2727d6a677acc8"
$firebaseGroup = "amoreiros"

Set-Location $PSScriptRoot

if (-not (Test-Path $apk)) {
    throw "APK nao encontrado em $apk - rode 'flutter build apk --release' antes."
}

Write-Host "== firebase appdistribution:distribute (grupo $firebaseGroup) ==" -ForegroundColor Cyan
& firebase appdistribution:distribute $apk --app $firebaseAppId --groups $firebaseGroup --release-notes "build $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
if ($LASTEXITCODE -ne 0) {
    throw "Falha ao distribuir via Firebase App Distribution."
}

Write-Host "Concluido." -ForegroundColor Green
