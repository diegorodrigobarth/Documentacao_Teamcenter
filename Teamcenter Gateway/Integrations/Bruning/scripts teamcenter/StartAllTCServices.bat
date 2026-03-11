@echo off

net start "Teamcenter 12 WEB Ambiente PRD"
if ERRORLEVEL 1 goto error

rem net start "Teamcenter Action Manager Service"
rem if ERRORLEVEL 1 goto error

net start "Teamcenter Dispatcher Module V12000.4.0.14_20210309.00"
if ERRORLEVEL 1 goto error

net start "Teamcenter Dispatcher Scheduler V12000.4.0.14_20210309.00"
if ERRORLEVEL 1 goto error

net start "Teamcenter FSC Service FSC_SRVTCCORP_PRD_siemens_aldo"
if ERRORLEVEL 1 goto error

net start "Teamcenter Process Manager"
if ERRORLEVEL 1 goto error

net start "Teamcenter Server Manager BRUPRD01_PoolA"
if ERRORLEVEL 1 goto error

rem net start "subscripmgrd"
rem if ERRORLEVEL 1 goto error

rem net start "taskmonitor"
rem if ERRORLEVEL 1 goto error

net start "Active Workspace Indexing Service"
if ERRORLEVEL 1 goto error

rem net start "Teamcenter Gateway GS"
rem if ERRORLEVEL 1 goto error
taskkill /f /im "VisView.exe"

call "D:\Siemens\Teamcenter12\tcroot\visassigner\run_visassigner.cmd"

call "D:\Siemens\Teamcenter12\tcroot\vispoolmanager\run_visservermgr.cmd"

exit
:error
echo Error starting service
pause