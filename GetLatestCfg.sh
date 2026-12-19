#!/bin/bash
# GetLatestCfg.sh - Get latest (Windows) Banking configuration filename.
#	12/18/26.	wmk.
#
# Usage. bash  GetLatestCfg.sh [-h]
#
#	-h = (optional) only display GetLatesCfg shell help
#
# Entry. user in BadAssVer (Windows branch) 
#
# Exit. environment var *badasscfg is latest configuration.
#
# Dependencies. BadAssVer/config.sh.WN1.badass.<version> file(s) exist.
#
# Modification History.
# ---------------------
# 12/18/26.	wmk.	original; adapted from BankingVer.
#
# [P1=-h]
#
P1=$1
# -h option code
if [ "${P1:0:1}" == "-" ];then
 option=${P1,,}
 if [ "$option" == "-h" ];then
  printf "%s\n" "GetLatestCfg - Get latest (Windows) BadAss configuration filename."
  printf "%s\n" "GetLatestCfg.sh [-h]"
  printf "%s\n" ""
  printf "%s\n" "  -h = (optional) only display GetLatestCfg shell help"
  printf "%s\n" ""
  printf "%s\n" "Results: *badasscfg is latest configuration."
  printf "%s\n" ""
  exit 0
 else
  printf "%s" "GetLatestCfg.sh [-h]"
  printf "%s\n" " unrecognized option '$P1' - exiting."
  exit 1
 fi		# have -h
fi	# have -
#	Environment vars:
if [ -z "$TODAY" ];then
 lclp1=$1
 . $sp/SetToday.sh -v
 P1=$lclp1
fi
#procbodyhere
pushd ./ > /dev/null
projpath=$installbase/Gnitnuocc/Accounting/BadAss/BadAssVer
cd $projpath
printf "%s\n" "In BadAssVer.. obtaining *git branches.."
git br > $TEMP_PATH/gitbranches.txt
grep -e "*Windows" $TEMP_PATH/gitbranches.txt > /dev/null
errcode=$?
if [ $errcode -ne 0 ];then
 git co Windows
 if [ $? -ne 0 ];then
  printf "%s\n" "** Commit changes on master branch before attempting GetLatestCfg **"
  read -p "Enter ctl-c to remain in Terminal: "
  exit 1
 fi
fi
ls config.sh.WN1.badass\.*.*.* > $TEMP_PATH/configlist.txt
# using '.' as separator, config is fields 5, 6, 7
gawk -F "." -f $projpath/awklatestcfg.txt  $TEMP_PATH/configlist.txt > $TEMP_PATH/configlist.tmp
#gawk -F "." 'BEGIN{cnt=0}END{ncnt=asort(configs,consrtd);for(i=0;i<=ncnt;i++)print consrtd[i]}{configs[cnt]=$5 "." $6 "." $7;cnt++}'  $TEMP_PATH/configlist.txt > $TEMP_PATH/configlist.tmp
wc -l $TEMP_PATH/configlist.tmp | gawk '{print "lncnt=" $1}' > $TEMP_PATH/lncnt.sh;chmod +x $TEMP_PATH/lncnt.sh;. $TEMP_PATH/lncnt.sh
gawk -v cnt=$lncnt '{if(NR == cnt)print "badasscfg=" $1;;}' $TEMP_PATH/configlist.tmp > badasscfg.sh;chmod +x badasscfg.sh
. ./badasscfg.sh
echo "$badasscfg (*badasscfg) is latest BadAss configuration."
popd > /dev/null
#endprocbody
echo "  GetLatestCfg complete."
$sp/LOGMSG "  GetLatestCfg complete."
# end GetLatestCfg.sh
