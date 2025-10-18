Submission Reminder Application

This repository contains a simple shell-script-based application designed to remind students of pending assignment submissions.

 i How to Run the Application

The application requires two main scripts to be executed sequentially:

Step 1: Create the Environment

The create_environment.sh script sets up the necessary directory structure, populates the configuration and data files, and makes all scripts executable.

Run the setup script:

./create_environment.sh


Follow the prompt: The script will ask you for your name and create the main application directory, e.g., submission_reminder_JohnDoe.

Test the Application: Navigate into the newly created directory and run the startup.sh script to see the initial reminder output (default assignment is "Shell Navigation").

cd submission_reminder_YourName
./startup.sh


Step 2: Change Configuration with the Copilot Script

The copilot_shell_script.sh demonstrates how to dynamically update the application's configuration without manually editing files.

Run the copilot script (from the same directory where you ran the setup script):

./copilot_shell_script.sh


Follow the prompt: Enter a new assignment name (e.g., Git or Data Structures).

Automatic Test: The script will automatically update the config/config.env file and then run startup.sh again to show the non-submission status for the new assignment you entered.
