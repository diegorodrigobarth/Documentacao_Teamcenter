@echo off
cls
@echo.
@echo    *********************************
@echo    ***                           ***
@echo    ***  APAGA E REGENERA CACHE   ***
@echo    ***                           ***
@echo    *********************************
@echo.
@echo.
@echo.
@echo.
@echo.

SET TC_ROOT=c:\siemens\TC11
SET TC_DATA=c:\siemens\tcdata

set Fms_BootStrap_Urls=http://KWPBIHAWC01:4544

call %TC_DATA%\tc_profilevars

cd %TC_ROOT%\Bin

generate_metadata_cache -u=infodba -p=infodba -g=dba -delete
generate_client_meta_cache -u=infodba -p=infodba -g=dba -t delete all
generate_metadata_cache -u=infodba -p=infodba -g=dba -force -log=c:\temp\CacheLog.log
generate_client_meta_cache -u=infodba -p=infodba -g=dba -t generate all 




