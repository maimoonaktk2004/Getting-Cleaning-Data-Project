Getting and Cleaning Data — Course Project
Overview

This repository contains the R script and documentation for the Getting and Cleaning Data course project.

The purpose of this project is to collect, merge, clean, and summarize data collected from the accelerometers of Samsung Galaxy S smartphones.

Files
run_analysis.R

This R script performs the complete data analysis:

Reads the training and test datasets.
Merges the training and test data.
Selects measurements containing mean() and std().
Uses descriptive activity names.
Assigns descriptive variable names.
Creates a tidy dataset containing the average of each measurement for each subject and activity.
Saves the final tidy dataset as tidy_data.txt.
tidy_data.txt

This is the final tidy dataset produced by run_analysis.R.

It contains 180 rows and 68 columns. Each row represents one subject and one activity, with the average of each selected measurement.

CodeBook.md

This file describes the variables, the original data, and the transformations performed during the analysis.

How to Run the Analysis
Place the UCI HAR Dataset folder inside the data folder.
Make sure run_analysis.R is in the working directory.
Open run_analysis.R in RStudio.
Run the script.
The script will create tidy_data.txt.
Result

The final dataset contains measurements averaged for each combination of subject and activity and is suitable for further analysis.