#!/bin/bash

PACKAGE="git"

if dpkg -l | grep -q "^ii  $PACKAGE "; then
    echo "[+] $PACKAGE is installed on this system."
    
    VERSION=$(dpkg -s $PACKAGE | grep "^Version:" | awk '{print $2}')
    DESC=$(dpkg -s $PACKAGE | grep "^Description:" | cut -d':' -f2-)
    
    echo "Version: $VERSION"
    echo "Description:$DESC"
else
    echo "[-] $PACKAGE is NOT installed."
fi

echo "--------------------------------------"
case $PACKAGE in
    git) echo "Git: The stupid content tracker that revolutionized collaboration." ;;
    *) echo "Unknown package philosophy." ;;
esac