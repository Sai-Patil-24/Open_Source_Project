#!/bin/bash

STUDENT="Sai Patil"
SOFTWARE="Git"

KERNEL=$(uname -r)
USER=$(whoami)
UPTIME=$(uptime -p)
CURRENT_DATE=$(date "+%a %b %d %T %Z %Y")

echo "======================================"
echo "  Open Source Audit - $STUDENT"
echo "======================================"
echo "Kernel            : $KERNEL"
echo "User              : $USER"
echo "Uptime            : $UPTIME"
echo "Date              : $CURRENT_DATE"
echo "Target Software   : $SOFTWARE"
echo "License           : GNU GPL v2"
echo "Welcome to the Git ecosystem analysis."