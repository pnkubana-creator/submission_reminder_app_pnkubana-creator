#!/bin/bash

# --- Environment Setup Script ---
# This script creates the necessary directory structure and files for the
# submission_reminder_app and makes all shell scripts executable.

# 1. Prompt the user for their name
echo "Please enter your name (for the directory name):"
read -r USER_NAME

# Basic input validation
if [[ -z "$USER_NAME" ]]; then
    echo "Name cannot be empty. Exiting."
    exit 1
fi

# Define the root directory name
APP_DIR="submission_reminder_${USER_NAME}"

echo "Creating application environment in: $APP_DIR"

# 2. Create the main directory and subdirectories
mkdir -p "$APP_DIR"/{assets,config,modules}

# Check if directory creation was successful
if [[ $? -ne 0 ]]; then
    echo "Error: Could not create directory $APP_DIR. Exiting."
    exit 1
fi

# --- 3. Populate Files with Content ---

# 3a. config/config.env
echo "Creating config/config.env..."
cat > "$APP_DIR/config/config.env" << EOF
# This is the config file
ASSIGNMENT="Shell Navigation"
DAYS_REMAINING=2
EOF

# 3b. modules/functions.sh
echo "Creating modules/functions.sh..."
cat > "$APP_DIR/modules/functions.sh" << EOF
#!/bin/bash

# Function to read submissions file and output students who have not submitted
function check_submissions {
    local submissions_file=\$1
    echo "Checking submissions in \$submissions_file for assignment: \$ASSIGNMENT"

    # Skip the header and iterate through the lines
    # Using 'dos2unix -q' to handle potential Windows line endings on the submissions file
    dos2unix -q "\$submissions_file" 2>/dev/null

    while IFS=, read -r student assignment status; do
        # Remove leading and trailing whitespace using sed
        student=\$(echo "\$student" | xargs)
        assignment=\$(echo "\$assignment" | xargs)
        status=\$(echo "\$status" | xargs)

        # Check if assignment matches and status is 'not submitted'
        if [[ "\$assignment" == "\$ASSIGNMENT" && "\$status" == "not submitted" ]]; then
            echo "Reminder: \$student has not submitted the \$ASSIGNMENT assignment!"
        fi
    done < <(tail -n +2 "\$submissions_file") # Skip the header
}
EOF

# 3c. reminder.sh (in the root directory)
echo "Creating reminder.sh..."
cat > "$APP_DIR/reminder.sh" << EOF
#!/bin/bash

# Source environment variables and helper functions
source ./config/config.env
source ./modules/functions.sh

# Path to the submissions file
submissions_file="./assets/submissions.txt"

# Print remaining time and run the reminder function
echo "============================================"
echo "      SUBMISSION REMINDER APPLICATION       "
echo "============================================"
echo "Assignment: \$ASSIGNMENT"
echo "Days remaining to submit: \$DAYS_REMAINING days"
echo "--------------------------------------------"

check_submissions \$submissions_file
echo "--------------------------------------------"
echo "Application check complete."
EOF

# 3d. assets/submissions.txt (Base content + 5 new records)
echo "Creating assets/submissions.txt with additional records..."
cat > "$APP_DIR/assets/submissions.txt" << EOF
student, assignment, submission status
Chinemerem, Shell Navigation, not submitted
Chiagoziem, Git, submitted
Divine, Shell Navigation, not submitted
Anissa, Shell Basics, submitted
Ifeanyi, Shell Navigation, not submitted
Ngozi, Git, not submitted
Uchenna, Shell Navigation, submitted
Chisom, Data Structures, not submitted
Emeka, Shell Navigation, not submitted
EOF

# 3e. startup.sh (The custom script for Task 1)
echo "Creating startup.sh..."
cat > "$APP_DIR/startup.sh" << EOF
#!/bin/bash

# --- Application Startup Script ---
# This script navigates to the application directory and executes the main reminder script.

# Define the root directory name (This assumes the script is run from one level up)
# Note: Since the create_environment.sh script is creating this file,
# we need to make sure the path is relative to the current execution directory.

# Navigate to the correct directory based on the location of this script's execution
# This will ensure 'reminder.sh' can find its config files.
cd "\$(dirname "\$0")" || { echo "Error: Failed to change directory. Exiting."; exit 1; }

echo "Starting the Submission Reminder App..."

# Execute the main application logic
./reminder.sh

echo "App execution finished."
EOF


# 4. Update permissions for all .sh files to executable
echo "Setting executable permissions for all .sh scripts..."
find "$APP_DIR" -type f -name "*.sh" -exec chmod +x {} \;

echo "--------------------------------------------"
echo "Environment setup complete! To test the application, navigate into the created directory and run the startup script:"
echo "cd $APP_DIR"
echo "./startup.sh"
echo "--------------------------------------------"

