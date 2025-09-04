param(
  [Parameter(Mandatory=$true)] [string]$account,
  [Parameter(Mandatory=$true)] [string]$endpoint,
  [Parameter(Mandatory=$true)] [string]$key,
  [string]$sitePath = "."
)

$indexPath = Join-Path $sitePath "index.html"
$errorPath = Join-Path $sitePath "404.html"

if (-not (Test-Path $indexPath)) { Write-Error "index.html nicht gefunden in $sitePath"; exit 1 }
if (-not (Test-Path $errorPath)) { Write-Error "404.html nicht gefunden in $sitePath"; exit 1 }

Write-Host "==> Lade index.html hoch..."
az storage blob upload --account-name $account --account-key $key `
  --container-name '$web' --name index.html --file $indexPath --overwrite

Write-Host "==> Lade 404.html hoch..."
az storage blob upload --account-name $account --account-key $key `
  --container-name '$web' --name 404.html --file $errorPath --overwrite

Write-Host "==> Upload fertig. Website: $endpoint" -ForegroundColor Green
