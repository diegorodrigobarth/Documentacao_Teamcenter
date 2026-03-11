@echo off



setlocal enabledelayedexpansion



SET TC_ROOT=C:\Siemens\tc14
SET TC_DATA=C:\Siemens\tcdata14
call %TC_DATA%\tc_profilevars



for /R C:\Siemens\tc14\bmide\client\samples %%f in (*.xml) do (

	(echo(%%~nf)|find /i "en_US" >nul && (
	echo Arquivo: [%%~nf] has en_US
	ECHO Skip Importing LOV: [%%~nf], Arquivo: [%%~ff]
	)||(
	
		(echo(%%~nf)|find /i "pt_BR" >nul && (
		echo Arquivo: [%%~nf] has pt_BR
		ECHO Skip Importing LOV: [%%~nf], Arquivo: [%%~ff]
		)||(
		echo Arquivo: [%%~nf] does not has en_US 
		echo Arquivo: [%%~nf] does not has pt_BR 	
		ECHO Importing Batch LOV: [%%~nf], Arquivo: [%%~ff]
		CALL %TC_ROOT%\bin\bmide_manage_batch_lovs.bat -u=infodba -p=infodba -g=dba -option=update -file=%%~ff
		)
	)
)
ECHO "---------------------------------------"



ECHO.&goto:eof