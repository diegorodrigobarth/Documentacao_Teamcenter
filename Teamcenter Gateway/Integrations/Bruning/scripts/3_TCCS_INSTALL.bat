@ECHO on
REM
ECHO Instalando TCCS
call 4_TESTE_JAVA.bat
IF DEFINED JAVA_HOME (exit /b 0)
set JRE_HOME=%JAVA_HOME% ECHO %JRE_HOME%
set JRE64_HOME=%JAVA_HOME% ECHO %JRE64_HOME%
IF NOT DEFINED JRE_HOME GOTO ERRO0
net use V: \\172.17.0.86\Produtos_TI
pushd V:\apps\TeamCenter\TeamCenter12.4.0.5\Tc12.4.0_patch_5_wntx64\wntx64\additional_applications\tccs_install
call tccsinst.exe -i silent -f V:\apps\TeamCenter\scripts\tccsinstaller.properties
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