##
#===================================================
# \copyright     2014-2019
#                Siemens Product Lifecycle Management Software Inc.
#                All Rights Reserved.
#===================================================
##

# --------------------------------------------------
# Project:       T4S
# File:          sap_get_ampldata.tcl
# --------------------------------------------------
# kh, 20100305


::TestScript::checkTestParam $argv

for {set x 0} {$x<10} {incr x} {
    set tipoprojeto "PT-"
    set ID [format %06s [expr 1 + $x]]
    set ProjectDef $tipoprojeto$ID
    puts $ProjectDef
    checkWBSElementExistance $ProjectDef $ProjectDef

    
if {$ret == "DOESNT_EXISTS"} {break}
}


	proc checkWBSElementExistance {ProjectDef WBSElementId} {
		set ret "DOESNT_EXISTS"
		set rc [dict get [::TPSAP::PROJECT::getProjectInfo2 "$ProjectDef"] Status]
		puts "Result: ::TPSAP::PROJECT::getProjectInfo2 finished with >$rc<"
	  
		foreach elem [lsort [array names ::ProjectResultDat "E_WBS_HIERARCHIE_TABLE:WBS_ELEMENT:*"]] {
		puts "::ProjectResultDat($elem) = >$::ProjectResultDat($elem)<"
			if {[string trim $::ProjectResultDat($elem)] == [string trim $WBSElementId]} {
			  set ret "EXISTS"
			  break
			}
	  }
	  return $ret
	}

