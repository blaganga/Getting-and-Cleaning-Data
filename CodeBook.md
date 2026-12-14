# Code Book

## Project Description

This project uses data collected from the accelerometers
and gyroscopes of the Samsung Galaxy S smartphone.

The objective is to create a tidy dataset containing
the average of selected measurements for each subject
and activity.

## Original Dataset

Human Activity Recognition Using Smartphones Dataset

The original experiment involved 30 volunteers
performing six different activities.

## Activities

1. WALKING
2. WALKING_UPSTAIRS
3. WALKING_DOWNSTAIRS
4. SITTING
5. STANDING
6. LAYING

## Variables

Subject:
Identifies the participant.
Values range from 1 to 30.

Activity:
Describes the activity performed by the participant.

Measurement variables:
66 numerical variables representing the averages
of the original mean and standard deviation measurements.

## Variable Naming Conventions

Time:
Time-domain signal.

Frequency:
Frequency-domain signal.

Accelerometer:
Measurement obtained from the accelerometer.

Gyroscope:
Measurement obtained from the gyroscope.

Body:
Body-related acceleration or angular velocity.

Gravity:
Gravity-related acceleration.

Magnitude:
Magnitude of a three-dimensional signal.

Mean:
Original mean measurement.

Std:
Original standard deviation measurement.

X, Y, Z:
Measurement axis.

## Units

The selected original measurements are normalized
and dimensionless.

The variables in the final dataset represent averages
of these normalized measurements.

## Data Transformations

The data cleaning process was performed using the
run_analysis.R script and consists of the following steps.

### Step 0: Download and unzip the dataset

The original Human Activity Recognition Using
Smartphones dataset was downloaded and extracted.

The dataset contains training and test data,
activity labels, subject identifiers, and feature names.

### Step 1: Merge the training and test datasets

The training and test datasets were loaded separately.

The rbind() function was used to combine:

- x_train and x_test into X
- y_train and y_test into Y
- subject_train and subject_test into Subject

This created a single dataset containing all observations.

### Step 2: Extract mean and standard deviation measurements

The grep() function was used to identify features
containing "mean()" or "std()" in their names.

Only these measurements were selected.

A total of 66 measurement variables were retained.

### Step 3: Use descriptive activity names

The numerical activity identifiers were replaced
with descriptive activity names using the
activity_labels.txt file.

The six activities are:

- WALKING
- WALKING_UPSTAIRS
- WALKING_DOWNSTAIRS
- SITTING
- STANDING
- LAYING

### Step 4: Label the dataset with descriptive variable names

The original measurement variable names were
transformed using the gsub() function.

The following replacements were performed:

- "t" at the beginning of a name was replaced with "Time".
- "f" at the beginning of a name was replaced with "Frequency".
- "Acc" was replaced with "Accelerometer".
- "Gyro" was replaced with "Gyroscope".
- "Mag" was replaced with "Magnitude".
- "BodyBody" was replaced with "Body".
- "-mean()" was replaced with "Mean".
- "-std()" was replaced with "Std".
- Remaining hyphens and parentheses were removed.

The Subject and Activity columns were then combined
with the selected measurements using data.frame().

### Step 5: Create an independent tidy dataset

The dplyr package was used to create the final dataset.

The data were grouped by Subject and Activity
using group_by().

The summarise() and across() functions were used
to calculate the arithmetic mean of each selected
measurement for every subject and activity.

The resulting dataset was ordered by Subject
and Activity using arrange().

### Step 6: Export the tidy dataset

The final tidy dataset was exported to a text file
named tidy_data.txt using write.table().

The output contains:

- 180 observations
- 68 variables
- 30 subjects
- 6 activities
- 66 averaged measurement variables

Each row represents a unique combination
of subject and activity.

## Final Dataset

File: tidy_data.txt

Observations: 180

Variables: 68

Each row represents one unique combination
of subject and activity.

The dataset contains no duplicate
subject-activity combinations.
