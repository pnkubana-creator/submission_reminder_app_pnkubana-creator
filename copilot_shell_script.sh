#!/bin/bash

# --- Copilot Shell Script for Configuration Update ---
# This script updates the ASSIGNMENT variable in the application's config file
# and then runs the startup script to check submissions for the new assignment.

# 1. Prompt the user for the new assignment name
echo "Please enter the NEW assignment name (e.g., Data Structures or Git):"
read -r NEW_ASSIGNMENT_NAME

# Basic input validation
if [[ -z "$NEW_ASSIGNMENT_NAME" ]]; then
    echo "Assignment name cannot be empty. Exiting."
    exit 1
fi

# 2. Assume the application directory follows the 'submission_reminder_{yourName}' pattern
# We will use a wildcard to find the directory, assuming only one exists or
# the user is running this script from the same level as the application directory.
APP_DIR_PATTERN="submission_reminder_*"
APP_DIR=$(find . -maxdepth 1 -type d -name "$APP_DIR_PATTERN" -print -quit)

if [[ -z "$APP_DIR" ]]; then
    echo "Error: Could not find the application directory matching '$APP_DIR_PATTERN'."
    echo "Please ensure you have run 'create_environment.sh' first."
    exit 1
fi

CONFIG_FILE="$APP_DIR/config/config.env"
STARTUP_SCRIPT="$APP_DIR/startup.sh"

# 3. Use sed to replace the ASSIGNMENT value in the config file (row 2)
echo "Updating ASSIGNMENT value in $CONFIG_FILE to: \"$NEW_ASSIGNMENT_NAME\""

# Explanation of sed command:
# 2s: target the second line of the file
# /^ASSIGNMENT=.*$: search for the line starting with ASSIGNMENT=
# a\: replace the whole line with the new value
# The '&' character in the replacement string needs to be escaped if the assignment name contains it.
# We use a different delimiter (';') to handle strings with spaces easily.
sed -i.bak "2s;^ASSIGNMENT=\".*\";ASSIGNMENT=\"$NEW_ASSIGNMENT_NAME\";" "$CONFIG_FILE"

# Clean up the backup file created by sed
rm -f "$CONFIG_FILE.bak"

echo "Configuration updated successfully."
echo "--------------------------------------------"

# 4. Rerun the startup.sh script to test the new configuration
echo "Re-running startup.sh to check for non-submissions for '$NEW_ASSIGNMENT_NAME'..."

# Ensure startup.sh is executable just in case
chmod +x "$STARTUP_SCRIPT"

"$STARTUP_SCRIPT"

