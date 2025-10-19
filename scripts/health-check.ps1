param(
  [Parameter(Mandatory=$false)][string]$Environment = "dev"
)
$ErrorActionPreference = 'Stop'
$rg = "rg-holidayflow-$Environment"
$app = "la-holidayflow-$Environment"

Write-Host "Checking resource group: $rg"
az group show -n $rg --only-show-errors | Out-Null

Write-Host "Checking site (Logic App Standard): $app"
$site = az webapp show -g $rg -n $app --only-show-errors | ConvertFrom-Json
if (-not $site) { throw "Site not found: $app" }

Write-Host "Site state: $($site.state)"
Write-Host "HTTPS Only: $($site.httpsOnly)"
Write-Host "Kind:      $($site.kind)"

Write-Host "Listing app settings (redacted)"
$settings = az webapp config appsettings list -g $rg -n $app --only-show-errors | ConvertFrom-Json
$settings | ForEach-Object { "{0} = ***" -f $_.name | Write-Output }

Write-Host "Health check complete."
