#!/bin/bash


max_tries_until_fail=${1:-10}

COUNTER_FILE="/tmp/.counter"

# Initialize counter file if it doesn't exist
if [[ ! -f "$COUNTER_FILE" ]]; then
    echo 0 > "$COUNTER_FILE"
fi

# Read current count
count=$(cat "$COUNTER_FILE")

# Increment count
count=$((count + 1))

# Save updated count
echo "$count" > "$COUNTER_FILE"

# Print message on the 10th invocation
if [[ "$count" -ge $max_tries_until_fail ]]; then
    echo "Unhealthy now!"
    exit 1
else
    echo "healthy!"
    exit 0
fi
