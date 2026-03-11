@echo off

setlocal enabledelayedexpansion

SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars

call  %TC_ROOT%\bin\clearlocks -assert_all_dead -u=infodba -p=infodba -g=dba