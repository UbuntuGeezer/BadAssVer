#!/bin/bash
echo " ** IncCyc.sh out-of-date **";exit 1
# IncCyc.sh - Increment cycle in specified version.
#	12/18/26.	wmk.
#.
# Usage. bash   IncCyc.sh [-h]
#
#	-h = only display IncCyc shell help
#	<type> = mn|ac|ba|bk|tw
#
# Entry.
#	CurrVersion = current main Accounting build level
#	CurrACVersion = current AC build level
#	CurrBAVersion = current BA build level
#	CurrBKVersion = current BK build level
#	CurrTWVersion = current TW build level
#
# Exit. Curr__Version cycle subfield incremented for appropriate
#	__ (e.g. 'mn' increments CurrVersion, 'ac' increments CurrACVersion)
#
# Modification History.
# ---------------------
# 12/18/26.	wmk.	original code; adapted from AcctgVersion.
#
# [$P1=-h]
#
P1=${1,,}
# -h option code
if [ "${P1:0:1}" == "-" ];then
 option=${P1,,}
 if [ "$option" == "-h" ];then
  printf "%s\n" "IncCyc - Increment Banking cycle."
  printf "%s\n" "IncCyc.sh [-h]"
  printf "%s\n" ""
  printf "%s\n" "  -h = (optional) only display IncCyc shell help"
  printf "%s\n" ""
  printf "%s\n" "Results: CurrBKVersion cycle subfield incremented"
  printf "%s\n" ""
  exit 0
 else
  printf "%s" "IncCyc.sh [-h]"
  printf "%s\n" " unrecognized option '$P1' - exiting."
  exit 1
 fi		# have -h
fi	# have -
if [ -z "$P1" ];then
 printf "%s" "IncCyc.sh [-h]"
 printf "%s\n" " missing parameter(s) - abandoned."
 exit 1
fi
gawk -F "." '{print $1 "." $2 "." ($3+1)}' CurrBKVersion > $TEMP_PATH/NewVersion
cp -pv CurrBKVersion CurrBKVersion.bak
cp -pv $TEMP_PATH/NewVersion CurrBKVersion
printf "%s\n" "ver.rev.cyc cyc updated in CurrBKVersion."
$codebase/Procs-Dev/ShowVersions.sh
# end IncCyc
