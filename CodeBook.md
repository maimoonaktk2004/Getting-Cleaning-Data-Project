Code Book — Getting and Cleaning Data Project
Description

This project uses data collected from the accelerometers of Samsung Galaxy S smartphones. The original data contains measurements collected from 30 subjects performing six different activities.

Source Data

The original dataset is the Human Activity Recognition Using Smartphones Dataset.

Data Processing

The following transformations were performed:

The training and test datasets were read into R.
The training and test datasets were merged.
Only measurements containing mean() and std() were extracted.
Activity numbers were replaced with descriptive activity names.
Descriptive variable names from features.txt were assigned to the measurements.
The subject identifiers and activity names were added to the dataset.
A second tidy dataset was created by calculating the average of each measurement for each subject and each activity.
Variables
subject

The identifier of the person who performed the activity. There are 30 subjects.

activity

The activity performed by the subject. There are six activities:

WALKING
WALKING_UPSTAIRS
WALKING_DOWNSTAIRS
SITTING
STANDING
LAYING
Measurement Variables

The remaining 66 variables are measurements selected from the original dataset because their names contain mean() or std().

The measurements describe accelerometer and gyroscope signals, including body acceleration, gravity acceleration, body acceleration jerk, body gyroscope, and frequency-domain measurements.

Final Tidy Dataset

The final tidy dataset contains:

180 rows
68 columns
30 subjects
6 activities
66 averaged measurement variables
1 subject variable
1 activity variable

Each row represents one subject performing one activity, with the average value of each selected measurement.

Output

The final tidy dataset is saved as:

tidy_data.txt