#!/bin/bash
# 2026-12-18   wmk.   original.
cat $folderbase/Machine/MachVersion/CurrVersion | \
 gawk '{if($1 != ENVIRON["CONFIG_VERSION"])print "**WARNING - CONFIG_VERSION is " ENVIRON["CONFIG_VERSION"] "  CurrVersion is " $1;;}'
