@echo off

net start "Teamcenter 12 WEB Ambiente PRD"
if ERRORLEVEL 1 goto error

rem net start "Teamcenter Action Manager Service"
rem if ERRORLEVEL 1 goto error

rem net start "Teamcenter Dispatcher Module V12000.4.0.14_20210309.00"
rem if ERRORLEVEL 1 goto error

rem net start "Teamcenter Dispatcher Scheduler V12000.4.0.14_20210309.00"
rem if ERRORLEVEL 1 goto error

rem net start "Teamcenter DispatcherClient V12000.4.0.14_20210309.00"
rem if ERRORLEVEL 1 goto error

rem scheduler
@echo "Iniciando dispatcher scheduler"
call "D:\Siemens\Teamcenter12\dispatcher\Scheduler\bin\runscheduler.bat"
rem Dispatcher Server Module
@echo "Iniciando dispatcher server"
call "D:\Siemens\Teamcenter12\dispatcher\Module\bin\runmodule.bat"
rem client
@echo "Iniciando dispatcher client"
call "D:\Siemens\Teamcenter12\dispatcher\DispatcherClient\bin\runDispatcherClient.bat"

net start "Teamcenter FSC Service FSC_SRVTCCORP_DEV_siemens_aldo"
if ERRORLEVEL 1 goto error

net start "Teamcenter Process Manager"
if ERRORLEVEL 1 goto error

net start "Teamcenter Server Manager BRUPRD01_PoolA"
if ERRORLEVEL 1 goto error

rem net start "subscripmgrd"
rem if ERRORLEVEL 1 goto error

rem net start "taskmonitor"
rem if ERRORLEVEL 1 goto error

rem net start "Active Workspace Indexing Service"
rem if ERRORLEVEL 1 goto error

rem net start "Teamcenter Gateway GS"
rem if ERRORLEVEL 1 goto error
start "D:\Siemens\Teamcenter12\tcroot\solr-8.6.3\runSolr.bat"

call "D:\Siemens\Teamcenter12\tcroot\visassigner\run_visassigner.cmd"

call "D:\Siemens\Teamcenter12\tcroot\vispoolmanager\run_visservermgr.cmd"

exit
:error
echo Error starting service
pause