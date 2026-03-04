@echo off
setlocal

echo Applying balanced stable power profile...
powercfg /setactive SCHEME_BALANCED

rem CPU min 5%
powercfg /setacvalueindex scheme_current sub_processor PROCTHROTTLEMIN 5
powercfg /setdcvalueindex scheme_current sub_processor PROCTHROTTLEMIN 5

rem CPU max 85% (stable default)
powercfg /setacvalueindex scheme_current sub_processor PROCTHROTTLEMAX 85
powercfg /setdcvalueindex scheme_current sub_processor PROCTHROTTLEMAX 85

rem Passive cooling policy
powercfg /setacvalueindex scheme_current sub_processor 94d3a615-a899-4ac5-ae2b-e4d8f634367f 0
powercfg /setdcvalueindex scheme_current sub_processor 94d3a615-a899-4ac5-ae2b-e4d8f634367f 0

rem Disable hibernation
powercfg /h off

powercfg /S scheme_current

echo.
echo Current processor max setting:
powercfg /query scheme_current sub_processor bc5038f7-23e0-4960-96da-33abaf5935ec

echo.
echo Done.
endlocal
