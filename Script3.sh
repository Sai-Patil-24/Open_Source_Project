#!/bin/bash

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "================ Directory Audit Report ================"
printf "%-15s | %-12s | %s\n" "Directory" "Permissions" "Size"
echo "--------------------------------------------------------"

for dir in "${DIRS[@]}"; do
    if [ -d "$dir" ]; then
        PERMS=$(ls -ld "$dir" | awk '{print $1}')
        SIZE=$(du -sh "$dir" 2>/dev/null | awk '{print $1}')
        printf "%-15s | %-12s | %s\n" "$dir" "$PERMS" "$SIZE"
    else
        echo "$dir does not exist on this system"
    fi
done

echo ""
echo "--- Checking Git Config Directory ---"
if [ -f "$HOME/.gitconfig" ]; then
    echo "Global config found at $HOME/.gitconfig"
else
    echo "No global git config found (You may need to run 'git config --global')."
fi