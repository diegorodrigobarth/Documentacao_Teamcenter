@echo off

setlocal enabledelayedexpansion

SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars

call D:\SIEMENS\Teamcenter12\tcroot\TcFTSIndexer\bin\runTcFTSIndexer.bat -task=objdata:index
