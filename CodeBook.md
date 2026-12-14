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

1. Training and test datasets were merged.
2. Only mean() and std() measurements were selected.
3. Activity identifiers were replaced with descriptive names.
4. Measurement variables were renamed descriptively.
5. Measurements were grouped by Subject and Activity.
6. The arithmetic mean was calculated for every
   selected measurement within each group.

## Final Dataset

File: tidy_data.txt

Observations: 180

Variables: 68

Each row represents one unique combination
of subject and activity.

The dataset contains no duplicate
subject-activity combinations.
