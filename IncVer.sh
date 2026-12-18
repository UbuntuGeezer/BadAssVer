#!/bin/bash
# IncVer.sh - Increment BadAss version.
#	12/18/26.	wmk.
#
# Usage. bash   IncVer.sh [-h]
#
#	-h = (optional) only display IncVer shell help
#
# Entry.
#	CurrBAVersion = current BA build level
#
# Exit. vv.nn.mm 'vv' incremented, nn, mm set = 0 in ..Version file
#
# Modification History.
# 12/18/26.	wmk.	(automated) Accounting path fixes (Windows).
# ---------------------
# 12/18/26.	wmk.	original code; adapted from AcctngVersion
#
# Notes. When the version level is advanced, the revision and cycle numbers
# automatically return to 0.
#
# [P1=-h]
P1=${1,,}
# -h option code
if [ "${P1:0:1}" == "-" ];then
 option=${P1,,}
 if [ "$option" == "-h" ];then
  printf "%s\n" "IncVer - Increment CurrBAversion."
  printf "%s\n" "IncVer.sh [-h]"
  printf "%s\n" ""
  printf "%s\n" "  -h = (optional) only display IncVer shell help"
  printf "%s\n" ""
  exit 0
 else
  printf "%s" "IncVer.sh [-h]"
  printf "%s\n" " unrecognized option '$P1' - exiting."
  exit 1
 fi		# have -h
fi	# have -
gawk -F "." '{newver=$1+1;print newver ".0.0"}' CurrBAVersion > $TEMP_PATH/NewVersion
cp -pv CurrBAVersion CurrBAVersion.bak
cp -pv $TEMP_PATH/NewVersion CurrBAVersion
printf "%s\n" "ver.rev.cyc rev updated in CurrBAVersion."
$codebase/Procs-Dev/ShowVersions.sh
# end IncVer.sh
