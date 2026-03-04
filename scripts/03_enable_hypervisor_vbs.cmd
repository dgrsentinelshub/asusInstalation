@echo off
setlocal

echo Re-enabling hypervisor and VBS/HVCI...
bcdedit /set hypervisorlaunchtype auto
bcdedit /set vsmlaunchtype auto

reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v EnableVirtualizationBasedSecurity /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v Enabled /t REG_DWORD /d 1 /f

sc config vmcompute start= demand

echo.
echo New boot config:
bcdedit /enum {current}

echo.
echo Reboot required.
endlocal
