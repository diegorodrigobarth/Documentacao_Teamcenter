@echo off

setlocal enabledelayedexpansion

SET TC_ROOT=D:\SIEMENS\Teamcenter12\tcroot
SET TC_DATA=D:\SIEMENS\Teamcenter12\tcdata
call %TC_DATA%\tc_profilevars

set CLS_auto_sync_node_hierarchy = false
call %TC_ROOT%\bin\smlutility -create_indexing_views
call %TC_ROOT%\bin\clsutility -u=infodba -p=infodba -g=dba -import -hierarchy -cid=ICM -include_instances
call %TC_ROOT%\bin\bmide_modeltool -u=infodba -p=infodba -g=dba -tool=all -mode=upgrade -target_dir=%TC_DATA%
call %TC_ROOT%\bin\bmide_generatetcplmxmlschema -u=infodba -p=infodba -g=dba -dir="%TC_DATA%"
call %TC_ROOT%\solr-8.9.0\TcSchemaToSolrSchemaTransform %TC_DATA%\ftsi\solr_schema_files
call %TC_ROOT%\TcFTSIndexer\bin\runTcFTSIndexer -task=objdata:clear
call %TC_ROOT%\TcFTSIndexer\bin\runTcFTSIndexer -task=objdata:index
set CLS_auto_sync_node_hierarchy = true
rem call D:\SIEMENS\Teamcenter12\tcroot\TcFTSIndexer\bin\runTcFTSIndexer.bat -task=objdata:index