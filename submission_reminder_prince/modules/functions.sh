#!/bin/bash

# Function to read submissions file and output students who have not submitted
function check_submissions {
    local submissions_file=$1
    echo "Checking submissions in $submissions_file for assignment: $ASSIGNMENT"

    # Skip the header and iterate through the lines
    # Using 'dos2unix -q' to handle potential Windows line endings on the submissions file
    dos2unix -q "$submissions_file" 2>/dev/null

    while IFS=, read -r student assignment status; do
        # Remove leading and trailing whitespace using sed
        student=$(echo "$student" | xargs)
        assignment=$(echo "$assignment" | xargs)
        status=$(echo "$status" | xargs)

        # Check if assignment matches and status is 'not submitted'
        if [[ "$assignment" == "$ASSIGNMENT" && "$status" == "not submitted" ]]; then
            echo "Reminder: $student has not submitted the $ASSIGNMENT assignment!"
        fi
    done < <(tail -n +2 "$submissions_file") # Skip the header
}
