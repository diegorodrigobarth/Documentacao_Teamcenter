@ECHO on
REM
net use v: \\172.17.0.86\Produtos_TI
SET NX_SETUP_DIR="V:\apps\teamcenter\NX_1965\SiemensNX-1965_wntx64\nx\"
SET NX_MSI_INSTALL="SiemensNX.msi"
SET NX_VERSION=NX1965
SET NX_ROOT_DIR="C:\Siemens\%NX_VERSION%"
SET NX_LICSERVER=28000@LIC01
SET NX_LICENSES=NX11110;NX13300N
REM IF EXIST B: net use B: /delete /y
ECHO.
title INSTALACAO DO %NX_VERSION% ... NAO FECHE ESTA JANELA!!!
FOR /F "tokens=1,2,3 delims=:," %%a IN ("%time%") DO SET /A HORA=%%a%%b%%c
FOR /F "tokens=1,2,3 delims=/" %%a IN ("%date%") DO SET DATA=%%c%%b%%a
SET DATE_TIME_LOG=%DATA%_%HORA%
SET INSTALL_LOG="c:\temp\%NX_VERSION%_%DATE_TIME_LOG%.log"
ECHO Instalando %NX_VERSION%.
ECHO.
ECHO.Log localizado em %INSTALL_LOG%
ECHO.
ECHO. Aguarde!
ECHO.
pushd %NX_SETUP_DIR%
start /wait msiexec /quiet /passive /l %INSTALL_LOG% /i %NX_MSI_INSTALL% ADDLOCAL=all SETUPTYPE=typical INSTALLDIR=%NX_ROOT_DIR%
popd
ECHO. Atualizando NX!
xcopy v:\apps\TeamCenter\PLMXML\V221_PLMXML_FILES\V221\VS2017\64Bit\plmxmlAdapterSE70.dll %NX_ROOT_DIR%\UGII /y
xcopy v:\apps\TeamCenter\PLMXML\V221_PLMXML_FILES\V221\VS2017\64Bit\plmxmlAdapterSE70.dll %NX_ROOT_DIR%\NXBIN /y
ECHO. Concluido!
ECHO.
ECHO. Instalacao concluida!
ECHO.
ECHO. Atualizando permissoes...
ECHO.
start /wait icacls %NX_ROOT_DIR% /grant Todos:(OI)F /T
ECHO. Atualizado!
ECHO.
ECHO Configurando Variaveis de Ambiente do NX...
ECHO.
ECHO. Aguarde...
SETX /M SPLM_LICENSE_BUNDLE %NX_LICENSES%
SETX /M SPLM_LICENSE_SERVER %NX_LICSERVER% 
rem SETX /m UGII_ENV_FILE %NX_ENV_FILE%
ECHO.
ECHO Instalacao completa!
ECHO.
GOTO FIM
:FIM
pause

