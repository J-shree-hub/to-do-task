#!/bin/bash

TASKS_FILE="../tasks/tasks.txt"
mkdir -p "$(dirname "$TASKS_FILE")"
touch "$TASKS_FILE"

read -p "Enter your task: " task
echo "$task" >> "$TASKS_FILE"
echo "Task added successfully!"
