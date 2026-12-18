#!/bin/bash
# SetVersion.sh - Set current BadAss version in branch.
#	12/18/26.	wmk.
#
# Usage. bash   SetVersion.sh -h|<branch> [-f]
#
#	-h = only display SetVersion shell help
#	<branch> = branch name (master, Windows, Lenovo, HPChrome)
#	-f = (optional) force set even if no CurrBAVersion changes
#
# Dependencies. The following files contain the build levels for each:
#	CurrBAVersion = current BadAss library version
#
#
# Modification History.
# ---------------------
# 12/18/26.	wmk.	original; adapted from BankingVer.
#
# P1=-h|<branch>, [P2=-f]
#
P1=$1
P2=${2,,}
# -h option code
if [ "${P1:0:1}" == "-" ];then
 option=${P1,,}
 if [ "$option" == "-h" ];then
  printf "%s\n" "SetVersion - Set current BadAss version."
  printf "%s\n" "SetVersion.sh -h|<branch> [-f]"
  printf "%s\n" ""
  printf "%s\n" "  -h = only display SetVersion shell help"
  printf "%s\n" "  <branch> = branch name (master, CB1, Lenovo, Windows)"
  printf "%s\n" "  -f = (optional)force set even if no CurrBAVersion changes"
  printf "%s\n" ""
  printf "%s\n" "Results: <branch> CurrBAVersion set."
  printf "%s\n" ""
  exit 0
 else
  printf "%s" "SetVersion.sh -h|<branch> [-f]"
  printf "%s\n" " unrecognized option '$P1' - exiting."
  exit 1
 fi		# have -h
fi	# have -
if [ -z "$P1" ];then
  printf "%s" "SetVersion.sh -h|<branch> [-f]"
  printf "%s\n" " missing parameter(s) - abandoned."
 exit 1
fi
forceit=0
if [ ! -z "$P2" ];then
 if [ "$P2" == "-f" ];then
  forceit=1
 else
  echo "SetVersion -h|<branch> [-f] unrecognized option $P2 - abandoned."
  exit 1
 fi		# P3 = -f
fi	# P2 specified
if [ $forceit -eq 0 ];then
 git st > $TEMP_PATH/gitstatus.txt
 grep -e "CurrBAVersion" $TEMP_PATH/gitstatus.txt > $TEMP_PATH/results.txt
 if ! test -s $TEMP_PATH/results.txt;then
  if [ "$P1" != "master" ];then
   echo "no CurrBAVersion changes - SetVersion exiting."
   exit 0
  fi	# not *master
 fi
fi		#end forceit 
gawk '{print "export curr_ver=" $0}' CurrBAVersion > curr_ver.sh;chmod +x curr_ver.sh
. ./curr_ver.sh
case "$P1" in
"Lenovo")
  git co $P1
 ;;
"HPChrome")
  git co $P1
 ;;
"Windows")
  git co $P1
 ;;
"master")
  # set update *master branch and set version tag.
  # switch to *master if not already there.
  git br > $TEMP_PATH/branches.txt
  grep -e "\*.*master" $TEMP_PATH/branches.txt
  if [ $? -ne 0 ];then
   git co master
  fi
  # determine if CurrBAVersion file changed.
  bachanged=0
  git st > $TEMP_PATH/changes.txt
  grep -e "CurrBAVersion" $TEMP_PATH/changes.txt
  if [ $? -eq 0 ];then bachanged=1;fi
  # check if no Version file changes.
  if [ $bachanged -eq 0 ];then
   if [ $forceit -eq 0 ];then
    echo " no Curr..Version file changes - exiting."
   else
     git add .
     git ci -m "forced *master update $TODAY1"
     git tag -l > $TEMP_PATH/tags.txt
     grep -e "$TODAY1" $TEMP_PATH/tags.txt > /dev/null
     if [ $? -eq 0 ];then
      echo "  tag $TODAY1 already exists; tag not added."
     else
      git tag -a -m "master tagged with $TODAY1." $TODAY1 HEAD
     fi # end tag defined
     echo " ** Be sure to 'push' origin master **"
   fi	# end force change
   exit 0
  fi	# end no Curr..Version changes
  # at least 1 ..Version file changed.
  # use git add to update with all changes, then add tags.
  grep -e "$ACCT_$curr_ver" $TEMP_PATH/tags.txt > /dev/null
  if [ $? -eq 0 ];then
   echo "  tag ACCT_$curr_ver already exists; tag not added."
  else
   git tag -a -m "master tagged with ACCT_$curr_ver." ACCT_$curr_ver HEAD
  fi # end tag defined
  # use git add to update with all changes, then add tags.
  git add .
  git ci -m "*master branch updated."
  git log -n 1 | gawk  -f awkgetcommit.txt > $TEMP_PATH/currcommit.sh
  chmod +x $TEMP_PATH/currcommit.sh;. $TEMP_PATH/currcommit.sh
  echo "current commit is: '$curr_commit'"
  # add additional tags for changed modules.
  if [ $bachanged -ne 0 ];then
    gawk '{print "export curr_baver=" $0}' CurrBAVersion > curr_baver.sh;chmod +x curr_baver.sh
	. ./curr_baver.sh
    git tag -a -m "master tagged with BA$curr_baver." BA$curr_baver HEAD
  fi
 ;;
*)
  echo "SetVersion <branch> unknown branch - abandoned."
 ;;
esac
# ---- common code for all but *master -----
# Note: the 'cp code below should use the *SYSID after the .sh instead
# of being hardwired to 'HP2.
if [ "$P1" != "master" ];then
    echo " in code for CurrBAVersion.."
    git co master -- CurrBAVersion
	# set BA_BUILD environment vars
    gawk -F "=" \
   '{if($1 ~ "export BA_BUILD")print $1 "=" ENVIRON["curr_baver"];else print $0}'\
     config.sh.$SYSID.badass > $TEMP_PATH/newconfig.sh
    cp -pv config.sh.$SYSID.badass config.sh.$SYSID.badass.bak
	#  cp -pv $TEMP_PATH/newconfig.sh config.sh.$SYSID.badass
    gawk \
    '{if($2 ~ "-----.*") {print $0;print"# " ENVIRON["TODAY1"] ".\twmk.\tset BA_BUILD to " ENVIRON["curr_baver"] "."}else print}' \
      $TEMP_PATH/newconfig.sh > config.sh.$SYSID.badass
    gawk -F "=" \
    git add .
    git ci -m "*$P1 updated to $curr_baver."
    git tag -l > $TEMP_PATH/tags.txt
    grep -e "BA$curr_baver" $TEMP_PATH/tags.txt > /dev/null
    if [ $? -eq 0 ];then
     echo "  tag BA$curr_baver already exists; tag not added."
    else
     git tag -a -m "$P1 updated to BA$curr_baver." BA$curr_baver HEAD
    fi
fi	# if not *master
# end SetVersion
