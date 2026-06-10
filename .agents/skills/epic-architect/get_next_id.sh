#!/usr/bin/env bash

# Directory where epics are stored
EPICS_DIR="docs/epics"
mkdir -p "$EPICS_DIR"

# Find the highest existing EPIC-XXXX number in the filenames
LAST_ID=$(find "$EPICS_DIR" -type f -name "EPIC-*.md" | grep -oE 'EPIC-[0-9]+' | grep -oE '[0-9]+' | sort -n | tail -n 1)

if [ -z "$LAST_ID" ]; then
    # No epics exist yet, start at 1
    NEXT_NUM=1
else
    # Strip leading zeros to treat as a standard integer, then increment
    NEXT_NUM=$((10#$LAST_ID + 1))
fi

# Format with a 4-digit zero padding (e.g., EPIC-0001)
printf "EPIC-%04d" "$NEXT_NUM"
