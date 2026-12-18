#!/bin/bash
# IncRev.sh - Increment BadAss revision.
#	12/18/26.	wmk.
#
# Usage. bash   IncRev.sh [-h]
#
#	-h = (optional) only display IncRev shell help.
#
# Entry.
#	CurrBAVersion = current BA build level
#
# Calls. Procs-Dev/ShowVersions.sh
#
# Modification History.
# ---------------------
# 12/18/26.	wmk.	original; adapted from BankingVersion.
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
  printf "%s\n" "IncRev - Increment BadAss revision."
  printf "%s\n" "IncRev.sh [-h]"
  printf "%s\n" ""
  printf "%s\n" "  -h = (optional) only display IncRev shell help"
  printf "%s\n" ""
  printf "%s\n" "Results: CurrBAVersion .rev field updated."
  printf "%s\n" ""
  exit 0
 else
  printf "%s" "IncRev.sh [-h]"
  printf "%s\n" " unrecognized option '$P1' - exiting."
  exit 1
 fi		# have -h
fi	# have -
gawk -F "." '{print $1 "." ($2+1) ".0"}' CurrBAVersion > $TEMP_PATH/NewVersion
cp -pv CurrBAVersion CurrBAVersion.bak
cp -pv $TEMP_PATH/NewVersion CurrBAVersion
printf "%s\n" "ver.rev.cyc rev updated in CurrBAVersion."
$codebase/Procs-Dev/ShowVersions.sh
# end IncRev.sh
