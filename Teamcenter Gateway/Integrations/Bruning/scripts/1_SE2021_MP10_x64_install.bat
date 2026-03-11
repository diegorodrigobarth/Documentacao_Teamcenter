@ECHO on
REM
SET SE_SETUP_DIR="\\172.17.0.86\Produtos_TI\apps\teamcenter\Solid_Edge_2021\Solid_Edge_2021\Solid Edge\"
SET SE_MSI_INSTALL="Siemens Solid Edge 2021.msi"
SET SE_UPDATE="\\172.17.0.86\Produtos_TI\apps\teamcenter\Solid_Edge_2021\Solid_Edge_MSI_MP10"
SET SE_VERSION=SE2021

SET SE_ROOT_DIR="C:\Siemens\%SE_VERSION%"
REM IF EXIST B: net use B: /delete /y
ECHO.
title INSTALACAO DO %SE_VERSION% ... NAO FECHE ESTA JANELA!!!
FOR /F "tokens=1,2,3 delims=:," %%a IN ("%time%") DO SET /A HORA=%%a%%b%%c
FOR /F "tokens=1,2,3 delims=/" %%a IN ("%date%") DO SET DATA=%%c%%b%%a
SET DATE_TIME_LOG=%DATA%_%HORA%
SET INSTALL_LOG="c:\temp\%SE_VERSION%_%DATE_TIME_LOG%.log"
ECHO Instalando %SE_VERSION%.
ECHO.
ECHO.Log localizado em %INSTALL_LOG%
ECHO.
ECHO. Aguarde!
ECHO.
pushd %SE_SETUP_DIR%
start /wait msiexec /quiet /passive /i %SE_MSI_INSTALL% /l* %INSTALL_LOG% INSTALLDIR=%SE_ROOT_DIR%
popd
ECHO.
ECHO. Instalacao concluida!
ECHO.
GOTO UPDATE
:UPDATE
FOR /F "tokens=1,2,3 delims=:," %%a IN ("%time%") DO SET /A HORA=%%a%%b%%c
FOR /F "tokens=1,2,3 delims=/" %%a IN ("%date%") DO SET DATA=%%c%%b%%a
SET DATE_TIME_LOG=%DATA%_%HORA%
SET UPDATE_QRM_LOG="c:\temp\%SE_VERSION%_%SE_UPDATE_VERSION%_%DATE_TIME_LOG%.log"
ECHO Atualizando para %SE_VERSION% - %SE_UPDATE_VERSION%.
ECHO.
ECHO. Log localizado em %UPDATE_QRM_LOG%
ECHO.
ECHO. Aguarde!
ECHO.
rem start /wait msiexec /quiet /passive /l %UPDATE_QRM_LOG% /i %SE_UPDATE%
call %SE_UPDATE% /s /v"/qn /L*v %UPDATE_QRM_LOG%"
rem IF NOT %ERRORLEVEL% == 0 GOTO ERRO2 
popd
ECHO. Concluido!
ECHO.
ECHO. Atualizando permissoes...
ECHO.
start /wait icacls %SE_ROOT_DIR% /grant Todos:(OI)F /T
setx -m SE_LICENSE_SERVER 28000@LIC01
ECHO. Atualizado!
ECHO.
popd & popd & popd & popd
ECHO.
ECHO.
ECHO Instalacao completa!
ECHO.

GOTO FIM
:FIM
pause

