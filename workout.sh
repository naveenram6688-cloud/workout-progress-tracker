#!/bin/bash

# Keep completed workouts and planned workouts in separate files.
FILE="workouts.csv"
SCHEDULE_FILE="scheduled_workouts.csv"

# Set up the files the first time the program runs.
if [ ! -f "$FILE" ]; then
echo "Date,Exercise,Sets,Reps,Weight" > "$FILE"
fi

if [ ! -f "$SCHEDULE_FILE" ]; then
echo "Date,Exercise,Sets,Reps,Weight" > "$SCHEDULE_FILE"
fi

# Keep showing the menu until the user decides to exit.
while true
do
echo ""
echo "=========================="
echo " WORKOUT TRACKER"
echo "=========================="
echo "1. Record a workout"
echo "2. View workout history"
echo "3. Schedule a workout"
echo "4. View scheduled workouts"
echo "5. Exit"
echo ""

read -p "Choose an option: " choice

case $choice in

1)
# Get the details of the workout.
read -p "Exercise name: " exercise
read -p "Number of sets: " sets
read -p "Reps per set: " reps
read -p "Weight (lbs): " weight

# Make sure the information is entered correctly before saving it.
if [[ -z "$exercise" ]] ||
[[ ! "$sets" =~ ^[0-9]+$ ]] ||
[[ ! "$reps" =~ ^[0-9]+$ ]] ||
[[ ! "$weight" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
echo "Invalid input. Please try again."
continue
fi

# Add today's date to the workout record.
date=$(date +%Y-%m-%d)

# Add the workout to the completed workout file.
echo "$date,$exercise,$sets,$reps,$weight" >> "$FILE"
echo "Workout successfully saved!"
;;

2)
# Show the workouts that have already been completed.
echo ""
echo "====== WORKOUT HISTORY ======"
cat "$FILE"
;;

3)
# Ask for the details of a workout planned for a future date.
read -p "Workout date (YYYY-MM-DD): " scheduled_date
read -p "Exercise name: " exercise
read -p "Number of sets: " sets
read -p "Reps per set: " reps
read -p "Weight (lbs): " weight

# Check that the date is valid and isn't in the past.
formatted_date=$(date -d "$scheduled_date" +%Y-%m-%d 2>/dev/null)

if [[ "$formatted_date" != "$scheduled_date" ]] ||
[[ "$scheduled_date" < "$(date +%Y-%m-%d)" ]] ||
[[ -z "$exercise" ]] ||
[[ ! "$sets" =~ ^[0-9]+$ ]] ||
[[ ! "$reps" =~ ^[0-9]+$ ]] ||
[[ ! "$weight" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
echo "Invalid input. Please try again."
continue
fi

# Keep planned workouts separate from completed workouts.
echo "$scheduled_date,$exercise,$sets,$reps,$weight" >> "$SCHEDULE_FILE"
echo "Workout successfully scheduled!"
;;

4)
# Show the workouts that are planned for later.
echo ""
echo "====== SCHEDULED WORKOUTS ======"
cat "$SCHEDULE_FILE"
;;

5)
# Close the program when the user is finished.
echo "Thanks for using Workout Tracker!"
break
;;

*)
# Let the user know if they choose something that isn't on the menu.
echo "Invalid option. Choose 1, 2, 3, 4, or 5."
;;

esac
done
