#!/usr/bin/env bash

# Expects the Epic ID as the first argument (e.g., EPIC-0001)
EPIC_ID=$1

if [ -z "$EPIC_ID" ]; then
    echo "Error: Epic ID argument required."
    exit 1
fi

TASKS_DIR=".tasks/$EPIC_ID"
mkdir -p "$TASKS_DIR"

# Find the highest existing task index for this specific epic
LAST_TASK_NUM=$(find "$TASKS_DIR" -type f -name "TSK-${EPIC_ID}-*.md" | grep -oE '[0-9]+$' | sort -n | tail -n 1)

if [ -z "$LAST_TASK_NUM" ]; then
    NEXT_NUM=1
else
    # Increment the number safely
    NEXT_NUM=$((10#$LAST_TASK_NUM + 1))
fi

# Format with a 2-digit zero padding (e.g., 01, 02)
printf "%02d" "$NEXT_NUM"
