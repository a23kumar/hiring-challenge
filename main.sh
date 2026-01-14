#!/bin/bash

# Answer is XRT-421-ZQP

TARGET_FILE_OUTPUT_PATH="/Users/adityakumar/hiring-challenge/output.txt"
SPACE_MISSIONS_FILE_PATH="/Users/adityakumar/hiring-challenge/space_missions.log"

# Step 1: Split the file into collumns with '|' as the delimiter
# Step 2: Filter out lines where the "Status" is not 'Completed'
# Step 3: Find the maximum value of "Duration"
# Step 4: Print the "Security Code" of the mission with the maximum "Duration" into the target file

awk -F '|' '$4 ~ /Completed/ { if (($6+0) > max) { max = $6+0; max_code = $8 } } END { print max_code, max }' "$SPACE_MISSIONS_FILE_PATH" > "$TARGET_FILE_OUTPUT_PATH"