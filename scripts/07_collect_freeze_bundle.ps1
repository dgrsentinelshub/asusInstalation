$ErrorActionPreference = "SilentlyContinue"

$outDir = "C:\Windows\Temp\asus-freeze-bundle"
New-Item -ItemType Directory -Path $outDir -Force | Out-Null

Get-Date | Out-File "$outDir\timestamp.txt" -Encoding utf8

Get-CimInstance Win32_OperatingSystem |
  Select-Object Caption, Version, BuildNumber, LastBootUpTime |
  Out-File "$outDir\os.txt" -Encoding utf8

Get-CimInstance Win32_VideoController |
  Select-Object Name, DriverVersion, DriverDate, Status, PNPDeviceID |
  Out-File "$outDir\video.txt" -Encoding utf8

cmd /c "bcdedit /enum {current}" > "$outDir\bcd.txt"
cmd /c "pnputil /enum-devices /class Display" > "$outDir\display_devices.txt"

Get-WinEvent -FilterHashtable @{LogName='System'; StartTime=(Get-Date).AddDays(-2)} |
  Where-Object { $_.Id -in 41,6008,4101,1001,219,129,153,17,18,19,7,51 } |
  Select-Object TimeCreated, Id, ProviderName, LevelDisplayName, Message |
  Out-File "$outDir\system_events_freeze.txt" -Encoding utf8

Get-WinEvent -FilterHashtable @{LogName='Application'; StartTime=(Get-Date).AddDays(-2)} |
  Where-Object { $_.ProviderName -match 'Application Error|Windows Error Reporting' } |
  Select-Object TimeCreated, Id, ProviderName, LevelDisplayName, Message |
  Out-File "$outDir\application_events.txt" -Encoding utf8

if (Test-Path "C:\Windows\Minidump") {
  Get-ChildItem "C:\Windows\Minidump" |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 10 Name, LastWriteTime, Length |
    Out-File "$outDir\minidumps.txt" -Encoding utf8
}

Write-Host "Freeze bundle written to: $outDir" -ForegroundColor Green
