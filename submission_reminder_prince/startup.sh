#!/bin/bash

# --- Application Startup Script ---
# This script navigates to the application directory and executes the main reminder script.

# Define the root directory name (This assumes the script is run from one level up)
# Note: Since the create_environment.sh script is creating this file,
# we need to make sure the path is relative to the current execution directory.

# Navigate to the correct directory based on the location of this script's execution
# This will ensure 'reminder.sh' can find its config files.
cd "$(dirname "$0")" || { echo "Error: Failed to change directory. Exiting."; exit 1; }

echo "Starting the Submission Reminder App..."

# Execute the main application logic
./reminder.sh

echo "App execution finished."
