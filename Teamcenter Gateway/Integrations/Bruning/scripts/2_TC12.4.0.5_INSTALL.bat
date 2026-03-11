@ECHO on
REM
rem net use V:\\172.17.0.86\Produtos_TI
pushd v:\apps\TeamCenter\scripts
rem start /wait V:\apps\TeamCenter\jdk-8u201-windows-x64.exe /s
rem call 4_TESTE_JAVA.bat
IF NOT DEFINED JAVA_HOME for /d %%i in ("c:\Program Files\Java\jre*") do set JAVA_HOME="%%i"
IF NOT DEFINED JAVA_HOME (exit /b 0)
set JRE_HOME=%JAVA_HOME%
set JRE64_HOME=%JAVA_HOME%
ECHO %JRE64_HOME
IF NOT DEFINED JRE_HOME GOTO ERRO0
pushd V:\apps\TeamCenter\TeamCenter12.4.0.5\Tc12.4.0_patch_5_wntx64\wntx64
call tem.bat -jre %JRE64_HOME% -s V:\apps\TeamCenter\scripts\silent_tc_only.xml
GOTO FIM
:ERRO0
POPD
ECHO.
ECHO *** ERROR ***
ECHO.
ECHO.
ECHO JAVA 1.8 NÃO LOCALIZADO...
ECHO.
ECHO. 
ECHO.
GOTO FIM
:FIM
POPD & POPD & POPD & POPD
ECHO.
ECHO.
ECHO. FINALIZADO!
ECHO.
ECHO.
PAUSE
EXIT