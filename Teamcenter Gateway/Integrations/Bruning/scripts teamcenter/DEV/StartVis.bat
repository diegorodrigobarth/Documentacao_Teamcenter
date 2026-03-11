@echo off

taskkill /f /im "VisView.exe"

call "D:\Siemens\Teamcenter12\tcroot\visassigner\run_visassigner.cmd"

call "D:\Siemens\Teamcenter12\tcroot\vispoolmanager\run_visservermgr.cmd"