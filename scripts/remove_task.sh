#!/bin/bash

TASKS_FILE="../tasks/tasks.txt"

if [[ ! -s "$TASKS_FILE" ]]; then
    echo "No tasks to delete."
    exit 0
fi

bash scripts/view_tasks.sh
read -p "Enter the task number to delete: " task_id

if sed -i "${task_id}d" "$TASKS_FILE"; then
    echo "Task #$task_id removed successfully."
else
    echo "Failed to remove task. Invalid ID?"
fi
