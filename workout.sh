#!/bin/bash

# Store all workout records in one CSV file.

# CSV makes the information easy to save between program sessions

# and allows workout data to be opened in spreadsheet programs.

FILE="workouts.csv"

# Check whether the workout history file already exists.

# If it does not exist, create it and add column headings.

# This prevents the program from trying to read or write to a missing file.

if [ ! -f "$FILE" ]; then

    echo "Date,Exercise,Sets,Reps,Weight" > "$FILE"

fi

# Keep the program running until the user chooses the exit option.

# A loop allows users to record multiple workouts without restarting the script.

while true

do

    # Display the main menu each time the loop starts.

    # Keeping the menu in one place avoids repeating the same code.

    echo ""

    echo "=========================="

    echo "      WORKOUT TRACKER"

    echo "=========================="

    echo "1. Record a workout"

    echo "2. View workout history"

    echo "3. Exit"

    echo ""

    # Ask the user which action they want to perform.

    read -p "Choose an option: " choice

    # Use a case statement to run the section that matches the user's choice.

    case $choice in

        1)

            # Collect the information needed to save a workout.

            # Each exercise record includes sets, reps, and weight.

            read -p "Exercise name: " exercise

            read -p "Number of sets: " sets

            read -p "Reps per set: " reps

            read -p "Weight (lbs): " weight

            # Validate the information before saving it.

            # Exercise names cannot be empty, and sets and reps must be whole numbers.

            # Weight can be a whole number or a decimal.

            # This helps prevent incorrect information from entering the CSV file.

            if [[ ! "$sets" =~ ^[0-9]+$ ]] ||

               [[ ! "$reps" =~ ^[0-9]+$ ]] ||

               [[ ! "$weight" =~ ^[0-9]+([.][0-9]+)?$ ]] ||

               [[ -z "$exercise" ]]; then

                # If any input is invalid, display an error and return to the menu.

                # The continue command prevents invalid information from being saved.

                echo "Invalid input. Please try again."

                continue

            fi

            # Automatically get the current date when the workout is recorded.

            # This allows the user to organize and review workouts by date.

            date=$(date +%Y-%m-%d)

            # Append the new workout to the CSV file.

            # The >> operator adds a new row without deleting previous workouts.

            echo "$date,$exercise,$sets,$reps,$weight" >> "$FILE"

            # Confirm that the workout was saved successfully.

            echo "Workout successfully saved!"

            ;;

        2)

            # Display all previously recorded workouts.

            # Reading from the CSV file allows workout history to remain available

            # even after the program has been closed and reopened.

            echo ""

            echo "====== WORKOUT HISTORY ======"

            cat "$FILE"

            ;;

        3)

            # Display an exit message and stop the loop.

            # The break command ends the program instead of returning to the menu.

            echo "Thanks for using Workout Tracker!"

            break

            ;;

        *)

            # Handle menu selections that are not 1, 2, or 3.

            # This keeps unexpected choices from causing the program to crash.

            echo "Invalid option. Choose 1, 2, or 3."

            ;;

    esac

done
