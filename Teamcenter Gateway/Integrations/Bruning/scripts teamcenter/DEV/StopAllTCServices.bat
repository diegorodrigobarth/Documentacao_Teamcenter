@echo off

net stop "Teamcenter 12 WEB Ambiente PRD"

rem net stop "Teamcenter Action Manager Service"

net stop "Teamcenter Dispatcher Module V12000.4.0.14_20210309.00"

net stop "Teamcenter Dispatcher Scheduler V12000.4.0.14_20210309.00"

net stop "Teamcenter FSC Service FSC_SRVTCCORP_DEV_siemens_aldo"

net stop "Teamcenter Process Manager"

net stop "Teamcenter Server Manager BRUPRD01_PoolA"

rem net stop "subscripmgrd"

rem net stop "taskmonitor"

rem net stop "Active Workspace Indexing Service"

rem net stop "Teamcenter Gateway GS"

taskkill /f /im "java.exe"

taskkill /f /im "VisView.exe"

pause