@echo off

setlocal enabledelayedexpansion

SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars

rem call D:\SIEMENS\Teamcenter12\tcroot\TcFTSIndexer\bin\runTcFTSIndexer.bat -task=objdata:clear
call D:\SIEMENS\Teamcenter12\tcroot\TcFTSIndexer\bin\runTcFTSIndexer.bat -task=objdata:index
call D:\SIEMENS\Teamcenter12\tcroot\TcFTSIndexer\bin\runTcFTSIndexer.bat -task=objdata:sync 
rem call D:\SIEMENS\Teamcenter12\tcroot\TcFTSIndexer\bin\runTcFTSIndexer.bat -task=objdata:recover
