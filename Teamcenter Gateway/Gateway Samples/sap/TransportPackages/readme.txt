Package: /TESISPLM/T4S_AMPL (This package provides functionality to maintain (read and write) the SAP "Approved manufacturer part list"):
- /TESISPLM/T4S_AMPL_READ            - Enables T4S to read the AMPL (approved manufacturer part list) for a given material. This is a similar functionality as provided by transaction "MP02 - Display AMPL Records".
- /TESISPLM/T4S_AMPL_UPDATE          - Enables T4S to maintain (update) the AMPL (approved manufacturer part list) for a given material. This is a similar functionality as provided by transaction "MP01 - Maintain AMPL Records".
- /TESISPLM/AMPL (Classic BADI Def.) - BADI (UserExit) for the AMPL update functionality provided by /TESISPLM/T4S_AMPL_UPDATE. This BADI can be used to implement additional logic on top of the AMPL update provided by /TESISPLM/T4S_AMPL_UPDATE.
- /TESISPLM/CL_EX_AMPL (Class)       - This is an internal class required for the /TESISPLM/AMPL BADI.
- /TESISPLM/IF_EX_AMPL (Interface)   - This is an internal interface required for the /TESISPLM/AMPL BADI.



Package: /TESISPLM/T4S_CALL_TRANSACTION:
- /TESISPLM/T4S_CALL_TRANSACTION     - Enables T4S to use the OOTB SAP call transaction functionality with enhanced security checks (e. g. if the user has access to the function group /TESISPLM/T4S_CALL_TRANSAC, if the user has access to the given TCODE, if the provided TCODE exists in SAP, ...).
- /TESISPLM/T4S_CT_IN_NEW_TASK       - Enables T4S to use the OOTB SAP call transaction functionality with enhanced security checks and the additional option STARTING NEW TASK for asynchronous calls



Package: /TESISPLM/T4S_ECM (This package provides functionality to read additional information about ECM objects like retrieving revision levels, object management records, alternative dates, effectivity, the maintenance variant data for a given ECM and a list of ECMs attached to a given object):
- /TESISPLM/REV_LEVEL_SELECT         - Enables T4S to read ECM revision level information. This is a wrapper around the OOTB SAP function "REVISION_LEVEL_SELECT".
- /TESISPLM/REV_LEVEL_TABLE          - Enables T4S to read ECM revision level information. This is a wrapper around the OOTB SAP function "REVISION_LEVEL_TABLE_EXPORT".
- /TESISPLM/ECM_OBJMGREC_READ        - Enables T4S to read the ECM affected item list (object management records).
- /TESISPLM/ECM_ALTDATES_READ        - Enables T4S to read the list of alternative dates for the given ECM number.
- /TESISPLM/ECM_EFFECTIVITY_READ     - Enables T4S to read the effectivity information for the given ECM number.
- /TESISPLM/ECM_VALUEASSIGN_READ     - Enables T4S to read the value assign information for the given ECM number.
- /TESISPLM/ECM_GET_ECM4OBJECT       - Enables T4S to read a list of all SAP ECMs linked to a given SAP object (like a material master).
- /TESISPLM/ECM_OBJTYPE_DEF_READ     - Enables T4S to read all existing ECM object type definitions like (01 = Bill Of Material, 02 = Material Master, ...).
- /TESISPLM/ECM_PROFILE_READ         - Enables T4S to read the SAP configuration settings for a given ECM profile.
- /TESISPLM/ECM_PROCESSOR_INIT       - Wrapper for SAP internal ECM_PROCESSOR_INIT to enable parameter effectivity for objects like Routings (including our read and change) or BOMs.



Package: /TESISPLM/T4S_ROUTING (This package provides functionality to change and read detailed information about existing SAP routings):
Tables:
- /TESISPLM/OPID                     - Database table holding Teamcenter/SAP routing operation ID combinations in order to identify such operations using this ID combination during a routing update. This functionality can be optional for a routing change transfer depending on the implementation requirements.
- /TESISPLM/OPID_B                   - Database table is a backup of /TESISPLM/OPID for data integrity reasons. This backup only contains a subset of information reflecting the currently performed transfer.
Functions:
- /TESISPLM/T4S_PRODORD_GET_OPR      - Enables T4S to read additional operation information including the internal routing operation ID for a given production order (in addition to BAPI_PRODORD_GET_DETAIL). This information is mainly about getting the link between the production order operation and the corresponding routing operation where the operation was copied from. IMPORTANT: This call has a dependency to the /TESISPLM/T4S_ROUTING_GET_INFO.
- /TESISPLM/T4S_ROUTING_CHANGE2      - Enables T4S to change SAP routings with support for different plan types like N = standard routing, E = equipment task list, ... This is similar to the SAP OOTB transactions like CA02 for a standard plan.
- /TESISPLM/T4S_ROUTING_GET_INFO     - Enables T4S to read SAP routings with support for different plan types like N = standard routing, E = equipment task list, ... This is similar to the SAP OOTB transactions like CA03 for a standard plan.
- /TESISPLM/T4S_ROUTING_GET_MAPL     - Enables T4S to get a list of all existing routings for a given material master.
- /TESISPLM/T4S_ROUTING_SEQ_ALL      - Enables T4S to get a list of all existing sequences for a given routing including already deleted sequences.
- /TESISPLM/T4S_RTG_GET_HIGHEST      - Enables T4S to get the highest (last used) task list and task list group counter within a given range of routing task lists (group numbers).
- /TESISPLM/T4S_RTG_CHG_STATUS       - Enables T4S to change the routing header status (can also be done with /TESISPLM/T4S_ROUTING_CHANGE2 but provides a better runtime performance).
- /TESISPLM/T4S_RTG_DEL_OPID_B       - Enables T4S to delete database table records of /TESISPLM/OPID_B. Please see the table description for more information.
- /TESISPLM/T4S_RTG_GET_OPID         - Enables T4S to read database table records of /TESISPLM/OPID. Please see the table description for more information.
- /TESISPLM/T4S_RTG_GET_OPID_B       - Enables T4S to read database table records of /TESISPLM/OPID_B. Please see the table description for more information.
- /TESISPLM/T4S_RTG_SET_OPID         - Enables T4S to insert database table records into /TESISPLM/OPID. Please see the table description for more information.
- /TESISPLM/T4S_RTG_SET_OPID_B       - Enables T4S to insert database table records into /TESISPLM/OPID_B. Please see the table description for more information.



Package: /TESISPLM/T4S_BOM (Enables T4S to read a BOM including order level path information)
- /TESISPLM/CT_EX_S_PATH_UPD4BOM     - Enables T4S to calculate the path (KANTE) for all BOM lines for a given BOM to be used for the component allocation in a routing.
- /TESISPLM/MAT_BOM_SELECT           - Enables T4S to read a list of all BOMs (including plant, BOM usage and alternative combinations) for a given material master.
- /TESISPLM/MAT_BOM_READ             - Enables T4S to read a BOM including the assembly flag per BOM line (similar to the transaction CS03).
- /TESISPLM/MAT_WHERE_USED           - Enables T4S to run a "material where used" query in SAP based on the internal SAP function CS_WHERE_USED_MAT.



Package: /TESISPLM/T4S_ZPTC (Implements the T4x Z-Table functionality used to transfer data from and triggered by SAP to an external system):
Database Tables:
- /TESISPLM/ZPTC                     - Database table holding information about a raised event triggered by SAP using a SAP UserExit or SAP BADI implementation. The meta information in this table is used to extract the corresponding object information from the SAP so that it can be sent to an external system.
Functions:
- /TESISPLM/ZPTC_DELETE              - Enables T4S to delete one /TESISPLM/ZPTC database record based on a given ID.
- /TESISPLM/ZPTC_DELETE_INTERN       - Similar to /TESISPLM/ZPTC_DELETE, but without RFC authority check. For internal (SAP UserExit/BADI) use only.
- /TESISPLM/ZPTC_DYN_DELETE          - Enables T4S to delete one or more /TESISPLM/ZPTC database records using a dynamic SQL approach.
- /TESISPLM/ZPTC_DYN_DELETE_INT      - Similar to /TESISPLM/ZPTC_DYN_DELETE, but without RFC authority check. For internal (SAP UserExit/BADI) use only.
- /TESISPLM/ZPTC_DYN_SEARCH          - Enables T4S to query the database table using a dynamic SQL approach.
- /TESISPLM/ZPTC_DYN_SEARCH_INT      - Similar to /TESISPLM/ZPTC_DYN_SEARCH, but without RFC authority check. For internal (SAP UserExit/BADI) use only.
- /TESISPLM/ZPTC_GET_DETAIL          - Enables T4S to read one /TESISPLM/ZPTC database record in detail based on a given ID.
- /TESISPLM/ZPTC_GET_DETAIL_INT      - Similar to /TESISPLM/ZPTC_GET_DETAIL, but without RFC authority check. For internal (SAP UserExit/BADI) use only.
- /TESISPLM/ZPTC_INSERT              - Enables T4S to insert one /TESISPLM/ZPTC database record.
- /TESISPLM/ZPTC_INSERT_INTERN       - Similar to /TESISPLM/ZPTC_INSERT, but without RFC authority check. For internal (SAP UserExit/BADI) use only.
- /TESISPLM/ZPTC_UPDATE              - Enables T4S to update one /TESISPLM/ZPTC database record.
- /TESISPLM/ZPTC_UPDATE_INTERN       - Similar to /TESISPLM/ZPTC_UPDATE, but without RFC authority check. For internal (SAP UserExit/BADI) use only.
Other objects (e. g. structures...)
- /TESISPLM/ZPTC_RESULT (structure)  - Internal structure transporting the table information. Used by the above mentioned functions.
- /TESISPLM/ZPTC_WHERE (structure)   - Internal structure transporting the dynamic SQL information. Used by the above mentioned functions.
- /TESISPLM/ZPTC (domain)            - Internal SAP number range object domain for generating a new and unique number for each database record.



Package: /TESISPLM/T4S_MISC (Miscellaneous function in order to enhance T4S OOTB functionality):
- /TESISPLM/MM_OBJ_LINK_MAINTAIN     - Enables T4S to create MM-DIR links based on the SAP Material Master instead of the SAP DIR.
- /TESISPLM/CM_OBJ_LINK_MAINTAIN     - Enables T4S to create ECM-DIR links based on the SAP Change Master instead of the SAP DIR.
- /TESISPLM/T4S_ARBPL_HEADER_GET     - Enables T4S to read detailed information about a given workcenter header.
- /TESISPLM/GET_ARBPL_HIERARCHY      - Enables T4S to read information about the hierarchy (e. g. the parent) of a given workcenter.
- /TESISPLM/UOM_ISO_TO_SAP           - Enables T4S to convert an UOM - ISO -> SAP.
- /TESISPLM/UOM_SAP_TO_ISO           - Enables T4S to convert an UOM - SAP -> ISO.
- /TESISPLM/UOM_INT2EXT              - Enables T4S to convert an UOM from the internal to the external format.
- /TESISPLM/T4S_READ_PLANTS          - Enables T4S to read information for one specific or all existing plants available in the SAP system.
- /TESISPLM/T4S_GETPONUMBER          - Enables T4S to read a Purchase Order Number and Purchasing Document Item information from SAP based on a given Material Master, Plant and Purchasing document category.
- /TESISPLM/T4S_GETSUPPLIERID        - Enables T4S to read a Supplier-ID and Supplier information from SAP based on a given Purchasing Document Number.
- /TESISPLM/GET_SN_OF_DOCUMENT       - Enables T4S to read all available serial numbers for a given object like a production order.
- /TESISPLM/PRODORD_OBJ_LINK_GET     - Enables T4S to read ProdOrd-DIR links based on the SAP Production Order instead of the SAP DIR.
- /TESISPLM/CONVERT_SRV_TIME2UTC     - Enables T4S to convert a given date and time from the SAP server timezone to UTC.
- /TESISPLM/CONVERT_UTC_TIME2SRV     - Enables T4S to convert a given date and time from UTC into the SAP server timezone.
- /TESISPLM/T4S_STDVALUEKEY_GET      - Enalbes T4S to read detailed information for a given standard value key or workcenter + plant combination.
- /TESISPLM/T4S_STORAGELOC4PLANT     - Enables T4S to read information for all storage locations for a given plant.
- /TESISPLM/NUMBER_GET_NEXT          - Enables T4S to get the next free number(s) for any given SAP number range object/interval combination.
- /TESISPLM/READ_LONGTEXT_LANGU      - Enables T4S to read all languages for which a long text exists for a given object



Package: /TESISPLM/T4S_PROJECT (Contains SAP project (WBS...) related functions):
- /TESISPLM/T4S_PSPNR_CONVERSION     - Enables T4S to convert the internal PSP-Element number into the external format and vice versa; Important: The external number has to be provided without a number pattern. Example: T-00001.J.S.1 -> T00001JS1.



Package: /TESISPLM/T4S_VENDOR (Contains SAP Vendor related functions):
- /TESISPLM/GET_VENDOR_CONTACTS      - Enables T4S to read detailed SAP Vendor contact information for a given SAP vendor.
- /TESISPLM/T4S_VENDOR_READ          - Enables T4S to read detailed SAP Vendor information (including locked/deletion flag and mail address information) for a given SAP vendor (wrapper for internal SAP call VENDOR_READ)



Package: /TESISPLM/T4S_BADI (Contains T4S BADI related functions):
- /TESISPLM/T4S_BADI                 - Enables T4S to call/trigger any custom functionality implemented using SAP ABAP code. The input data from T4S to the SAP ABAP code is transported using a generic key value approach (10 pairs with 255 characters each).



Package: /TESISPLM/T4S_EQUI (Contains T4S Equipment Master related functions):
- /TESISPLM/EQUI_ASSIGN_PARTNER      - Enables T4S to assign a partner to an existing equipment master in SAP.
- /TESISPLM/EQUI_CHANGE_STATUS       - Enables T4S to change the user status of an existing equipment master in SAP.
- /TESISPLM/EQUI_GET_STATUS_EXT      - Enables T4S to read the user status of an existing equipment master in SAP.



Package: /TESISPLM/T4S_FUNCLOC (Contains T4S Functional Location related functions):
- /TESISPLM/FLOC_CHANGE_STATUS       - Enables T4S to change the user status of an existing functional location in SAP.



Package: /TESISPLM/T4S_MM (Contains T4S Material Master related functions):
- /TESISPLM/MM_ATTACH_URL            - Enables T4S to add URL attachments to a given MM (similar to the "Services for object" functionality provided by MM01 and MM02).
- /TESISPLM/MM_FOLLOWUP_MAINTAIN     - Enables T4S to maintain the attribute FOLLOW_UP in a recursive way as it is not possible to set this value for a material which is already a follow up for other materials.
- /TESISPLM/T4S_MM_READ_TAX_IND      - Enables T4S to read the tax indicator (purchase view) for a given Material Master.
- /TESISPLM/MRP_AREA_GET_ALL         - Enables T4S to get MRP area data for given Material Master.
- /TESISPLM/MRP_AREA_INFO            - Enables T4S to get MRP area information. This function is a wrapper around the OOTB SAP function 'MD_MRP_AREA_INFO'.
- /TESISPLM/MRP_LEVEL_CHANGE         - Enables T4S to perform a DiBe change with data for a given Material Master. This function is a wrapper around the OOTB SAP function 'MD_MRP_LEVEL_CHANGE_DATA'.
- /TESISPLM/MRP_LEVEL_CHANGE_DEL     - Enables T4S to perform a DiBe set/unset deletion flag for a given Material Master. This function is a wrapper around the OOTB SAP function 'MD_MRP_LEVEL_CHANGE_DELETION'.
- /TESISPLM/MRP_LEVEL_CREATE         - Enables T4S to perform a DiBe create with data for a given Material Master. This function is a wrapper around the OOTB SAP function 'MD_MRP_LEVEL_CREATE_DATA'.
- /TESISPLM/T4S_READ_PROD_VERS       - Enables T4S to read one or all production versions for a given Material Master/Plant combination.
- /TESISPLM/MM_GET_CONFIGURATION     - Enables T4S to read the configuration of a SAP material variant.
- /TESISPLM/T4S_CONVERT_EXT2INT      - Enables T4S to convert the external material number into the internal format. This functionality is similar to BAPI_CONVERSION_EXT2INT2.
- /TESISPLM/T4S_CONVERT_INT2EXT      - Enables T4S to convert the internal material number into the external format. This functionality is similar to BAPI_CONVERSION_INT2EXT2.
- /TESISPLM/MM_READ_SINGLE           - Enables T4S to call MATERIAL_READ_ALL_SINGLE in systems where this call is not remote enabled anymore (wrapper).
- /TESISPLM/T4S_MM_READ_COMPLETE     - Enables T4S to read a material master across all plants, sales orgs, ...
- /TESISPLM/T4S_MM_READ_SERNOS       - Enables T4S to read one or more serial numbers for a given material master.
- /TESISPLM/MM_READ_EXPORT_CTRL      - Enables T4S to read export control information for a given material master.



Package: /TESISPLM/T4S_DIR (Contains SAP DIR related functions):
- /TESISPLM/T4S_DIR_FILES_IMPORT     - Enables T4S to checkin DIR originals (physical files) without using sapftp/saphttp. The file checkin is done using a binary stream over RFC.
- /TESISPLM/T4S_DIR_FILE_EXPORT      - Enables T4S to checkout a DIR original (physical files) without using sapftp/saphttp. The file checkout is done using a binary stream over RFC.
- /TESISPLM/T4S_DIR_CHANGE_ADMIN     - Enables T4S to change a DIR in admin mode. This allows T4S for example to change the DIR even if the existing DIR status would not allow it.
- /TESISPLM/DIR_SETSTATUS_ADMIN      - Enables T4S to change a DIR status in admin mode. This allows T4S for example to change the DIR status even if the existing DIR status would not allow it.



Package: /TESISPLM/T4S_PCM (Contains SAP COSTING related functions):
- /TESISPLM/COSTEST_GETEXPLOSION     - Enables T4S to get a multi level structure information for a given calculation.
- /TESISPLM/FIND_CALCULATION         - Enables T4S to search calculations sorted by calculation date.