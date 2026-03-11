@ECHO on
setlocal
IF NOT DEFINED JAVA_HOME for /d %%i in ("c:\Program Files\Java\jre*") do set JAVA_HOME="%%i"
IF NOT DEFINED JAVA_HOME (exit /b 0)
echo --> Setting configuration and properties.
type "V:\apps\TeamCenter\OfficeClient\OfficeClient.properties" |repl "C:\Program Files\Java\jre1.8.0_251" %JAVA_HOME% L >"c:\temp\OfficeClientNew.properties"
type "c:\temp\OfficeClientNew.properties" |repl "szPath=C:\Program Files\Java\jre1.8.0_251" %JAVA_HOME% L >"c:\temp\OfficeClient.properties"
DEL c:\temp\OfficeClientNew.properties
PUSHD V:\apps\TeamCenter\OfficeClient\
START /WAIT setup.exe /s /v/qn /f1"c:\temp\OfficeClient.properties" /f2"C:\Temp\setup.log"
endlocal
ECHO.
ECHO.
ECHO. FINALIZADO!
ECHO.
ECHO.
PAUSE
EXIT