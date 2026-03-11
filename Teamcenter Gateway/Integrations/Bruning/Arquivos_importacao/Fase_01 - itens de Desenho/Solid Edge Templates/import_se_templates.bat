@echo off



setlocal enabledelayedexpansion



SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars



for /R %%f in (*.dft) do (
ECHO Importando SOlid Edge Templates: [%%~nf], Arquivo: [%%~ff]
CALL %TC_ROOT%\bin\import_file.exe -u=infodba -p=infodba -g=dba -item=%%~nf -relationType=IMAN_specification -de=a -f=%%~ff -d=%%~nf -ref=SE-draft -type="SE Draft"
)
ECHO "---------------------------------------"



ECHO.&goto:eof