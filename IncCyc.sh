#!/bin/bash
# IncCyc.sh - Increment cycle in BadAss version.
#	12/18/26.	wmk.
#.
# Usage. bash   IncCyc.sh [-h]
#
#	-h = (optional) only display IncCyc shell help
#
# Entry.
#	CurrBAVersion = current BA build level
#
# Exit. CurrBAVersion cycle subfield incremented
#
# Modification History.
# ---------------------
# 12/18/26.	wmk.	original code; adapted from BankingVer.
#
# [$P1=-h]
#
P1=${1,,}
# -h option code
if [ "${P1:0:1}" == "-" ];then
 option=${P1,,}
 if [ "$option" == "-h" ];then
  printf "%s\n" "IncCyc - Increment BadAss cycle."
  printf "%s\n" "IncCyc.sh [-h]"
  printf "%s\n" ""
  printf "%s\n" "  -h = (optional) only display IncCyc shell help"
  printf "%s\n" ""
  printf "%s\n" "Results: CurrBAVersion cycle subfield incremented"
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
gawk -F "." '{print $1 "." $2 "." ($3+1)}' CurrBAVersion > $TEMP_PATH/NewVersion
cp -pv CurrBAVersion CurrBAVersion.bak
cp -pv $TEMP_PATH/NewVersion CurrBAVersion
printf "%s\n" "ver.rev.cyc cyc updated in CurrBAVersion."
$codebase/Procs-Dev/ShowVersions.sh
# end IncCyc
