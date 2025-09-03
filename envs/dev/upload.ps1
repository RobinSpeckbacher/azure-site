param(
  [Parameter(Mandatory=$true)] [string]$account,
  [Parameter(Mandatory=$true)] [string]$endpoint,
  [string]$sitePath = "."
)

$indexPath = Join-Path $sitePath "index.html"
$errorPath = Join-Path $sitePath "404.html"

if (-not (Test-Path $indexPath)) { Write-Error "index.html nicht gefunden in $sitePath"; exit 1 }
if (-not (Test-Path $errorPath)) { Write-Error "404.html nicht gefunden in $sitePath"; exit 1 }

Write-Host "==> Upload nach Storage Account '$account'..."
az storage blob upload --account-name $account --container-name '$web' `
  --name index.html --file $indexPath --auth-mode login --overwrite

az storage blob upload --account-name $account --container-name '$web' `
  --name 404.html --file $errorPath --auth-mode login --overwrite

Write-Host "==> Upload fertig. Website: $endpoint" -ForegroundColor Green

