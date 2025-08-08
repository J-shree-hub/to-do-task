#!/bin/bash

TASKS_FILE="../tasks/tasks.txt"

if [[ ! -s "$TASKS_FILE" ]]; then
    echo "No tasks found."
    exit 0
fi

nl -w2 -s'. ' "$TASKS_FILE"
