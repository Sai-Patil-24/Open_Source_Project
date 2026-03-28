#!/bin/bash

LOG_FILE=${1:-"/var/log/syslog"}
KEYWORD=${2:-"git"}
COUNT=0

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File $LOG_FILE not found or permission denied."
    exit 1
fi

echo "Analyzing $LOG_FILE for keyword: '$KEYWORD'..."

while IFS= read -r line; do
    if echo "$line" | grep -iq "$KEYWORD"; then
        ((COUNT++))
    fi
done < "$LOG_FILE"

echo "--------------------------------------"
echo "Keyword '$KEYWORD' found $COUNT times."
echo "--------------------------------------"
echo "Here are the last 3 occurrences:"
grep -i "$KEYWORD" "$LOG_FILE" | tail -n 3