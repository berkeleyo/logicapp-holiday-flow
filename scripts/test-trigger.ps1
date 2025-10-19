param(
  [Parameter(Mandatory=$true)][string]$InvokeUrl,
  [Parameter(Mandatory=$false)][string]$Employee = "demo.user@contoso.com",
  [Parameter(Mandatory=$false)][string]$StartDate = "2025-11-01",
  [Parameter(Mandatory=$false)][string]$EndDate = "2025-11-02",
  [Parameter(Mandatory=$false)][string]$Reason = "Annual Leave"
)
$ErrorActionPreference = 'Stop'

$body = @{
  employee  = $Employee
  startDate = $StartDate
  endDate   = $EndDate
  reason    = $Reason
} | ConvertTo-Json -Depth 4

Write-Host "POST $InvokeUrl"
$response = Invoke-WebRequest -Method POST -Uri $InvokeUrl -Body $body -ContentType "application/json"
Write-Host "Status: $($response.StatusCode)"
Write-Host "Body: $($response.Content)"
