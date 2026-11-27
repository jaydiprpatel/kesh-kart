param(
  [ValidateSet('customer', 'barber')]
  [string]$Portal = 'customer',
  [string]$VapidKey = $env:KESH_KART_WEB_VAPID_KEY
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$appRoot = Split-Path -Parent $PSScriptRoot
$platformRoot = Split-Path -Parent $appRoot

Push-Location $appRoot
try {
  $defines = @("--dart-define=KESHKART_WEB_PORTAL=$Portal")
  if ($Portal -eq 'customer') {
    if ([string]::IsNullOrWhiteSpace($VapidKey)) {
      throw 'Set KESH_KART_WEB_VAPID_KEY before building the customer portal.'
    }
    $defines += "--dart-define=KESH_KART_WEB_VAPID_KEY=$VapidKey"
  }

  flutter build web --release --no-web-resources-cdn @defines
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

  node "$platformRoot\scripts\cache_bust_flutter_web.js" "$appRoot\build\web"
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
} finally {
  Pop-Location
}
