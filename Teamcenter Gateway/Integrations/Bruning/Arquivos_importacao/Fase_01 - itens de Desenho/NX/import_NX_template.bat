@echo off



setlocal enabledelayedexpansion



SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars



for /R %%f in (*.pax) do (
ECHO Importando PAX: [%%~nf], Arquivo: [%%~ff]
CALL %TC_ROOT%\bin\import_file.exe -u=infodba -p=infodba -g=dba -de=a -f="%%~ff" -d=%%~nf -ref=Text -type="Text"
)
ECHO "---------------------------------------"



ECHO.&goto:eof