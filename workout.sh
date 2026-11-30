#!/bin/bash

# Keep completed workouts and planned workouts in a seperate file.
FILE="workouts.csv"

# Create  files with column names first time the program runs 
SCHEDULE_FILE="scheduled_workouts.csv"

# Create the workout history file if it does not exist.
if [ ! -f "$FILE" ]; then
echo "Date,Exercise,Sets,Reps,Weight" > "$FILE"
fi

# Create the scheduled workout file if it does not exist.
if [ ! -f "$SCHEDULE_FILE" ]; then
echo "Date,Exercise,Sets,Reps,Weight" > "$SCHEDULE_FILE"
fi

# Keep the menu showing until the user chooses exit.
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
# Collect workout information.
read -p "Exercise name: " exercise
read -p "Number of sets: " sets
read -p "Reps per set: " reps
read -p "Weight (lbs): " weight

# Validate workout information.
if [[ -z "$exercise" ]] ||
[[ ! "$sets" =~ ^[0-9]+$ ]] ||
[[ ! "$reps" =~ ^[0-9]+$ ]] ||
[[ ! "$weight" =~ ^[0-9]+([.][0-9]+)?$ ]]; then

echo "Invalid input. Please try again."
continue
fi

# Get the current date.
date=$(date +%Y-%m-%d)

# Save the workout.#!/bin/bash

# Store completed workout records in a CSV file.
FILE="workouts.csv"

# Store scheduled workouts in a separate CSV file.
SCHEDULE_FILE="scheduled_workouts.csv"

# Create the workout history file if it does not exist.
if [ ! -f "$FILE" ]; then
echo "Date,Exercise,Sets,Reps,Weight" > "$FILE"
fi

# Create the scheduled workout file if it does not exist.
if [ ! -f "$SCHEDULE_FILE" ]; then
echo "Date,Exercise,Sets,Reps,Weight" > "$SCHEDULE_FILE"
fi

# Keep the program running until the user chooses exit.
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
# Collect workout information.
read -p "Exercise name: " exercise
read -p "Number of sets: " sets
read -p "Reps per set: " reps
read -p "Weight (lbs): " weight

# Validate workout information.
if [[ -z "$exercise" ]] ||
[[ ! "$sets" =~ ^[0-9]+$ ]] ||
[[ ! "$reps" =~ ^[0-9]+$ ]] ||
[[ ! "$weight" =~ ^[0-9]+([.][0-9]+)?$ ]]; then

echo "Invalid input. Please try again."
continue
fi

# Get the current date.
date=$(date +%Y-%m-%d)

# Save the workout.
echo "$date,$exercise,$sets,$reps,$weight" >> "$FILE"

echo "Workout successfully saved!"
;;

2)
# Show workouts that have already been completed.
echo ""
echo "====== WORKOUT HISTORY ======"
cat "$FILE"
;;

3)
# Get details for a future workout that the user can use later.
read -p "Workout date (YYYY-MM-DD): " scheduled_date
read -p "Exercise name: " exercise
read -p "Number of sets: " sets
read -p "Reps per set: " reps
read -p "Weight (lbs): " weight

# Verify dates.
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

# Save the scheduled workout.
echo "$scheduled_date,$exercise,$sets,$reps,$weight" >> "$SCHEDULE_FILE"

echo "Workout successfully scheduled!"
;;

4)
# Display all upcoming scheduled workouts.
echo ""
echo "====== SCHEDULED WORKOUTS ======"
cat "$SCHEDULE_FILE"
;;

5)
# Exit the program.
echo "Thanks for using Workout Tracker!"
break
;;

*)
# Handle invalid menu selections.
echo "Invalid option. Choose 1, 2, 3, 4, or 5."
;;

esac

done
echo "$date,$exercise,$sets,$reps,$weight" >> "$FILE"

echo "Workout successfully saved!"
;;

2)
# Display completed workout history.
echo ""
echo "====== WORKOUT HISTORY ======"
cat "$FILE"
;;

3)
# Collect information for a future workout.
read -p "Workout date (YYYY-MM-DD): " scheduled_date
read -p "Exercise name: " exercise
read -p "Number of sets: " sets
read -p "Reps per set: " reps
read -p "Weight (lbs): " weight

# Validate the scheduled date.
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

# Save the scheduled workout.
echo "$scheduled_date,$exercise,$sets,$reps,$weight" >> "$SCHEDULE_FILE"

echo "Workout successfully scheduled!"
;;

4)
# Display all upcoming scheduled workouts.
echo ""
echo "====== SCHEDULED WORKOUTS ======"
cat "$SCHEDULE_FILE"
;;

5)
# Exit the program.
echo "Thanks for using Workout Tracker!"
break
;;

*)
# Handle invalid menu selections.
echo "Invalid option. Choose 1, 2, 3, 4, or 5."
;;

esac

done
