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

## List of Variables

The final tidy dataset contains 68 variables:

- Subject: Identifier of the participant (1 to 30).
- Activity: Descriptive name of the activity performed.
- 66 measurement variables representing the average of
  selected mean and standard deviation measurements.

Each measurement variable is averaged for every unique
combination of Subject and Activity.

### Time Domain Measurements

The following variables are derived from time-domain signals.

#### Body Acceleration

1. TimeBodyAccelerometerMeanX
2. TimeBodyAccelerometerMeanY
3. TimeBodyAccelerometerMeanZ
4. TimeBodyAccelerometerStdX
5. TimeBodyAccelerometerStdY
6. TimeBodyAccelerometerStdZ

These variables describe the mean and standard deviation
of body acceleration along the X, Y, and Z axes.

#### Gravity Acceleration

7. TimeGravityAccelerometerMeanX
8. TimeGravityAccelerometerMeanY
9. TimeGravityAccelerometerMeanZ
10. TimeGravityAccelerometerStdX
11. TimeGravityAccelerometerStdY
12. TimeGravityAccelerometerStdZ

These variables describe gravity acceleration
measurements along the three axes.

#### Body Acceleration Jerk

13. TimeBodyAccelerometerJerkMeanX
14. TimeBodyAccelerometerJerkMeanY
15. TimeBodyAccelerometerJerkMeanZ
16. TimeBodyAccelerometerJerkStdX
17. TimeBodyAccelerometerJerkStdY
18. TimeBodyAccelerometerJerkStdZ

These variables describe changes in body acceleration
over time.

#### Body Angular Velocity

19. TimeBodyGyroscopeMeanX
20. TimeBodyGyroscopeMeanY
21. TimeBodyGyroscopeMeanZ
22. TimeBodyGyroscopeStdX
23. TimeBodyGyroscopeStdY
24. TimeBodyGyroscopeStdZ

These variables describe angular velocity
measurements obtained from the gyroscope.

#### Body Angular Velocity Jerk

25. TimeBodyGyroscopeJerkMeanX
26. TimeBodyGyroscopeJerkMeanY
27. TimeBodyGyroscopeJerkMeanZ
28. TimeBodyGyroscopeJerkStdX
29. TimeBodyGyroscopeJerkStdY
30. TimeBodyGyroscopeJerkStdZ

These variables describe changes in angular velocity
over time.

### Time Domain Magnitude Measurements

31. TimeBodyAccelerometerMagnitudeMean
32. TimeBodyAccelerometerMagnitudeStd

33. TimeGravityAccelerometerMagnitudeMean
34. TimeGravityAccelerometerMagnitudeStd

35. TimeBodyAccelerometerJerkMagnitudeMean
36. TimeBodyAccelerometerJerkMagnitudeStd

37. TimeBodyGyroscopeMagnitudeMean
38. TimeBodyGyroscopeMagnitudeStd

39. TimeBodyGyroscopeJerkMagnitudeMean
40. TimeBodyGyroscopeJerkMagnitudeStd

These variables describe the magnitude of
three-dimensional acceleration and angular velocity
signals in the time domain.

### Frequency Domain Measurements

The following variables are derived from
frequency-domain signals obtained using the
Fast Fourier Transform (FFT).

#### Body Acceleration

41. FrequencyBodyAccelerometerMeanX
42. FrequencyBodyAccelerometerMeanY
43. FrequencyBodyAccelerometerMeanZ
44. FrequencyBodyAccelerometerStdX
45. FrequencyBodyAccelerometerStdY
46. FrequencyBodyAccelerometerStdZ

#### Body Acceleration Jerk

47. FrequencyBodyAccelerometerJerkMeanX
48. FrequencyBodyAccelerometerJerkMeanY
49. FrequencyBodyAccelerometerJerkMeanZ
50. FrequencyBodyAccelerometerJerkStdX
51. FrequencyBodyAccelerometerJerkStdY
52. FrequencyBodyAccelerometerJerkStdZ

#### Body Angular Velocity

53. FrequencyBodyGyroscopeMeanX
54. FrequencyBodyGyroscopeMeanY
55. FrequencyBodyGyroscopeMeanZ
56. FrequencyBodyGyroscopeStdX
57. FrequencyBodyGyroscopeStdY
58. FrequencyBodyGyroscopeStdZ

### Frequency Domain Magnitude Measurements

59. FrequencyBodyAccelerometerMagnitudeMean
60. FrequencyBodyAccelerometerMagnitudeStd

61. FrequencyBodyAccelerometerJerkMagnitudeMean
62. FrequencyBodyAccelerometerJerkMagnitudeStd

63. FrequencyBodyGyroscopeMagnitudeMean
64. FrequencyBodyGyroscopeMagnitudeStd

65. FrequencyBodyGyroscopeJerkMagnitudeMean
66. FrequencyBodyGyroscopeJerkMagnitudeStd

These variables describe the mean and standard deviation
of frequency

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


## Final Dataset

The final dataset, saved in "tidy_data.txt", contains:

- 180 observations
- 68 variables
- 30 subjects
- 6 activities
- 66 averaged measurement variables

Each row represents a unique combination
of subject and activity.
