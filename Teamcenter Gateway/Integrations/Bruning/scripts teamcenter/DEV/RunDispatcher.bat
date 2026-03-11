@echo on

rem scheduler
@echo "Iniciando dispatcher scheduler"
call "D:\Siemens\Teamcenter12\dispatcher\Scheduler\bin\runscheduler.bat"
rem Dispatcher Server Module
@echo "Iniciando dispatcher server"
call "D:\Siemens\Teamcenter12\dispatcher\Module\bin\runmodule.bat"
rem client
@echo "Iniciando dispatcher client"
call "D:\Siemens\Teamcenter12\dispatcher\DispatcherClient\bin\runDispatcherClient.bat"
