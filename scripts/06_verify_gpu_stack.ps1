$ErrorActionPreference = "SilentlyContinue"

Write-Host "=== Active GPU Drivers ===" -ForegroundColor Cyan
Get-CimInstance Win32_VideoController |
  Select-Object Name, DriverVersion, DriverDate, Status |
  Format-Table -AutoSize

Write-Host "=== Display PnP bindings ===" -ForegroundColor Cyan
cmd /c "pnputil /enum-devices /class Display"

Write-Host "=== Key system events (last 2h) ===" -ForegroundColor Cyan
Get-WinEvent -FilterHashtable @{LogName='System'; StartTime=(Get-Date).AddHours(-2)} |
  Where-Object { $_.Id -in 41,6008,4101,1001,219 } |
  Select-Object TimeCreated, Id, ProviderName, LevelDisplayName, Message |
  Format-Table -AutoSize

Write-Host "" 
Write-Host "Expected for this FX506LH setup:" -ForegroundColor Yellow
Write-Host "- NVIDIA GeForce GTX 1650 -> 32.0.15.9571 or newer"
Write-Host "- Intel(R) UHD Graphics -> 31.0.101.2115 or newer"
