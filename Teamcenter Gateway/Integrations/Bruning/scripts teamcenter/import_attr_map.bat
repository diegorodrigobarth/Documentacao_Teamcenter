@echo off



setlocal enabledelayedexpansion



SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars



for /R %%f in (*.txt) do (
ECHO Importando Mapeamento de atributos: [%%~ff]
CALL %TC_ROOT%\bin\import_attr_mappings.exe -u=infodba -p=infodba -g=dba -file="%%~ff"
)
ECHO "---------------------------------------"



ECHO.&goto:eof