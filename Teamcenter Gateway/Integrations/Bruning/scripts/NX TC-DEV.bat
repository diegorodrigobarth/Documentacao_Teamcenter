set FMS_HOME=C:\Siemens\Teamcenter12\tccs_dev
set UGII_ENV_FILE=\\fscluster03\Projects\PLM_TC_Biblioteca\DEV\Config_NX\ugii_env.dat

%FMS_HOME%\bin\fccstat -kill
%FMS_HOME%\bin\fccstat -start
rem %FMS_HOME%\bin\fccstat -purge
rem %FMS_HOME%\bin\fccstat -clear

call "C:\Users\michelb\Desktop\openinnx_dev.nxtcxml"