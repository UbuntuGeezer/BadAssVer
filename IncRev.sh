#!/bin/bash
echo " ** IncRev.sh out-of-date **";exit 1
# IncRev.sh - Increment Accounting revision in specified version.
#	12/18/26.	wmk.
#
# Usage. bash   IncRev.sh [-h]
#
#	-h = (optional) only display IncRev shell help.
#
# Entry.
#	CurrBKVersion = current BK build level
#
# Calls. Procs-Dev/ShowVersions.sh
#
# Modification History.
# ---------------------
# 12/18/26.	wmk.	original; adapted from AcctngVersion.
#
# Notes. When the revision level is advanced, the cycle number automatically
# returns to 0.
#
# [P1=-h]
#
P1=${1,,}
# -h option code
if [ "${P1:0:1}" == "-" ];then
 option=${P1,,}
 if [ "$option" == "-h" ];then
  printf "%s\n" "IncRev - Increment revision in specified version."
  printf "%s\n" "IncRev.sh [-h]"
  printf "%s\n" ""
  printf "%s\n" "  -h = (optional) only display IncRev shell help"
  printf "%s\n" ""
  printf "%s\n" "Results: Curr__Version of specified <type> updated."
  printf "%s\n" ""
  exit 0
 else
  printf "%s" "IncRev.sh [-h]"
  printf "%s\n" " unrecognized option '$P1' - exiting."
  exit 1
 fi		# have -h
fi	# have -
gawk -F "." '{print $1 "." ($2+1) ".0"}' CurrBKVersion > $TEMP_PATH/NewVersion
cp -pv CurrBKVersion CurrBKVersion.bak
cp -pv $TEMP_PATH/NewVersion CurrBKVersion
printf "%s\n" "ver.rev.cyc rev updated in CurrBKVersion."
$codebase/Procs-Dev/ShowVersions.sh
# end IncRev.sh
