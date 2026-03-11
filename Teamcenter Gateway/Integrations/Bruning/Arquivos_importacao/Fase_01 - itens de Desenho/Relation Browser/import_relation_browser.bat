@echo off



setlocal enabledelayedexpansion



SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars



for /R %%f in (*.xml) do (
ECHO Importando XMLRenderingStylesheet: [%%~nf], Arquivo: [%%~ff]
CALL %TC_ROOT%\bin\import_file.exe -u=infodba -p=infodba -g=dba -de=r -f=%%~ff -d=%%~nf -ref=Rv1XMLFile -type=Relations Configuration File
)
ECHO "---------------------------------------"



ECHO.&goto:eof