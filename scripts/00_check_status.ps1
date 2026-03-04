$ErrorActionPreference = "SilentlyContinue"

Write-Host "=== OS ===" -ForegroundColor Cyan
Get-CimInstance Win32_OperatingSystem |
  Select-Object Caption, Version, BuildNumber, OSArchitecture, LastBootUpTime |
  Format-List

Write-Host "=== GPU Stack ===" -ForegroundColor Cyan
Get-CimInstance Win32_VideoController |
  Select-Object Name, DriverVersion, DriverDate, Status, PNPDeviceID |
  Format-Table -AutoSize

Write-Host "=== Display Devices (PnP) ===" -ForegroundColor Cyan
Get-PnpDevice -Class Display |
  Select-Object Status, Problem, FriendlyName, InstanceId |
  Format-Table -AutoSize

Write-Host "=== Boot Config ===" -ForegroundColor Cyan
cmd /c "bcdedit /enum {current}"

Write-Host "=== Vanguard ===" -ForegroundColor Cyan
cmd /c "sc query vgc"
cmd /c "sc query vgk"

Write-Host "=== Freeze-related events (last 6h) ===" -ForegroundColor Cyan
Get-WinEvent -FilterHashtable @{LogName='System'; StartTime=(Get-Date).AddHours(-6)} |
  Where-Object { $_.Id -in 41,6008,4101,1001,219,129,153,17,18,19,7,51 } |
  Select-Object TimeCreated, Id, ProviderName, LevelDisplayName, Message |
  Format-Table -AutoSize
