@echo off
setlocal

echo Enabling Riot Vanguard startup...
sc config vgc start= auto
sc start vgc

echo.
echo vgc status:
sc query vgc

echo.
echo vgk status:
sc query vgk

endlocal
