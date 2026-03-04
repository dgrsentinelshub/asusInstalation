@echo off
setlocal

set INF=C:\Drivers\Intel2115\Graphics\iigd_dch.inf

if not exist "%INF%" (
  echo Intel INF not found:
  echo %INF%
  exit /b 1
)

echo Removing old Intel display INF if present...
pnputil /delete-driver oem14.inf /uninstall /force

echo Installing Intel iGPU driver from local INF...
pnputil /add-driver "%INF%" /install

echo.
echo Display devices now:
pnputil /enum-devices /class Display

echo.
echo Reboot recommended.
endlocal
