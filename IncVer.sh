#!/bin/bash
echo " ** IncVer.sh out-of-date **";exit 1
# IncVer.sh - Increment Accounting version in specified type.
#	12/18/26.	wmk.
#
# Usage. bash   IncVer.sh [-h]
#
#	-h = (optional) only display IncVer shell help
#
# Entry.
#	CurrBKVersion = current BK build level
#
# Exit. vv.nn.mm 'vv' incremented, nn, mm set = 0 in ..Version file
#
# Modification History.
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
  printf "%s\n" "IncVer - Increment CurrBKversion."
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
gawk -F "." '{newver=$1+1;print newver ".0.0"}' CurrBKVersion > $TEMP_PATH/NewVersion
cp -pv CurrBKVersion CurrBKVersion.bak
cp -pv $TEMP_PATH/NewVersion CurrBKVersion
printf "%s\n" "ver.rev.cyc rev updated in CurrBKVersion."
$codebase/Procs-Dev/ShowVersions.sh
# end IncVer.sh
