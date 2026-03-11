@echo off

setlocal enabledelayedexpansion

SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars

call %TC_ROOT%\bin\manage_model_files -u=infodba -p=infodba -g=dba -syncToDb

call %TC_ROOT%\bin\bmide_generatetcplmxmlschema.bat -u=infodba -p=infodba -g=dba

call %TC_ROOT%\bin\bmide_setupknowledgebase.bat -u=infodba -p=infodba -g=dba -regen=false

call %TC_ROOT%\bin\bmide_modeltool.bat -u=infodba -p=infodba -g=dba -tool=all -mode=install -target_dir="%TC_DATA%" -model_file=%TC_DATA%\model\model.xml

call %TC_ROOT%\solr-8.9.0\TcSchemaToSolrSchemaTransform.bat %TC_DATA%\ftsi\solr_schema_files

