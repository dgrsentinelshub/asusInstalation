@echo off
setlocal

echo Disabling hypervisor and VBS/HVCI for stability...
bcdedit /set hypervisorlaunchtype off
bcdedit /set vsmlaunchtype off

reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v EnableVirtualizationBasedSecurity /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v Enabled /t REG_DWORD /d 0 /f

sc config vmcompute start= disabled
sc stop vmcompute

echo.
echo New boot config:
bcdedit /enum {current}

echo.
echo Reboot required.
endlocal
