@echo off



setlocal enabledelayedexpansion



SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars




ECHO Adding Users to Teamcenter...
CALL %TC_ROOT%\bin\make_user.exe -u=infodba -p=infodba -g=dba -file=
ECHO All users added successfully!