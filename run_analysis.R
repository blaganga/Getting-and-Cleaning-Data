# Getting and Cleaning Data - Course Project
# Human Activity Recognition Using Smartphones

# Step 0: Download and unzip the dataset

url <- paste0(
  "https://d396qusza40orc.cloudfront.net/",
  "getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
)

if (!file.exists("Dataset.zip")) {
  download.file(url, destfile = "Dataset.zip",
                mode = "wb")
}

if (!dir.exists("UCI HAR Dataset")) {
  unzip("Dataset.zip")
}

path <- "UCI HAR Dataset"

# Step 1: Merge training and test datasets

features <- read.table(
  file.path(path, "features.txt"),
  stringsAsFactors = FALSE
)

activities <- read.table(
  file.path(path, "activity_labels.txt"),
  stringsAsFactors = FALSE
)

x_train <- read.table(
  file.path(path, "train/X_train.txt")
)

y_train <- read.table(
  file.path(path, "train/y_train.txt")
)

subject_train <- read.table(
  file.path(path, "train/subject_train.txt")
)

x_test <- read.table(
  file.path(path, "test/X_test.txt")
)

y_test <- read.table(
  file.path(path, "test/y_test.txt")
)

subject_test <- read.table(
  file.path(path, "test/subject_test.txt")
)

X <- rbind(x_train, x_test)
Y <- rbind(y_train, y_test)
Subject <- rbind(subject_train, subject_test)

# Step 2: Extract mean and standard deviation

selected <- grep(
  "mean\\(\\)|std\\(\\)",
  features[, 2]
)

X <- X[, selected]

selected_names <- features[selected, 2]

# Step 3: Use descriptive activity names

activity_names <- activities[
  match(Y[, 1], activities[, 1]), 2
]

# Step 4: Label variables descriptively

variable_names <- selected_names

variable_names <- gsub(
  "^t", "Time", variable_names
)

variable_names <- gsub(
  "^f", "Frequency", variable_names
)

variable_names <- gsub(
  "Acc", "Accelerometer", variable_names
)

variable_names <- gsub(
  "Gyro", "Gyroscope", variable_names
)

variable_names <- gsub(
  "Mag", "Magnitude", variable_names
)

variable_names <- gsub(
  "BodyBody", "Body", variable_names
)

variable_names <- gsub(
  "-mean\\(\\)", "Mean", variable_names
)

variable_names <- gsub(
  "-std\\(\\)", "Std", variable_names
)

variable_names <- gsub(
  "-", "", variable_names
)

variable_names <- gsub(
  "\\(\\)", "", variable_names
)

colnames(X) <- variable_names

data <- data.frame(
  Subject = Subject[, 1],
  Activity = activity_names,
  X,
  check.names = FALSE
)

# Step 5: Create independent tidy dataset

library(dplyr)

tidy_data <- data %>%
  group_by(Subject, Activity) %>%
  summarise(
    across(
      .cols = all_of(variable_names),
      .fns = mean
    ),
    .groups = "drop"
  ) %>%
  arrange(Subject, Activity)

# Export tidy dataset

write.table(
  tidy_data,
  file = "tidy_data.txt",
  row.names = FALSE,
  quote = FALSE
)

# Verify dimensions

dim(tidy_data)

head(tidy_data)

View(tidy_data)
