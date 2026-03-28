#!/bin/bash

echo "=== Welcome to the Manifesto Generator ==="
echo "Please answer the following three questions:"
echo ""

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one sentence, what does digital 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would love to build and share freely: " SHARE

FILE="manifesto_saipatil.txt"
DATE=$(date '+%d %B %Y')

echo "OPEN SOURCE MANIFESTO - $DATE" > "$FILE"
echo "----------------------------------------" >> "$FILE"
echo "I believe that digital freedom means: $FREEDOM." >> "$FILE"
echo "Tools like $TOOL prove that we can build brilliant things without locking them away." >> "$FILE"
echo "In the future, I commit to the open-source ethos by building $SHARE and sharing it with the world." >> "$FILE"
echo "----------------------------------------" >> "$FILE"
echo "Signed, Sai Patil (24MIM10260)" >> "$FILE"

echo ""
echo "[+] Manifesto successfully saved to $FILE"
echo "[+] Displaying contents:"
echo ""
cat "$FILE"