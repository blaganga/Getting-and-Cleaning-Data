# Getting and Cleaning Data Course Project

## Overview

This repository contains the R script and documentation
for the Getting and Cleaning Data Course Project.

The project processes the Human Activity Recognition
Using Smartphones dataset.

## Repository Contents

- run_analysis.R: R script used to clean, transform data and obtain the tidy dataset.
- tidy_data.txt: Final tidy dataset obtained.
- CodeBook.md: Description of variables, data, transformations or work performed to clean up the data 
- README.md: Instructions and project documentation.

## Requirements

- R
- dplyr package
- Internet connection for downloading the original dataset

## How to Run the Analysis

1. Download or clone this repository.
2. Open R or RStudio.
3. Set the working directory to the repository folder.
4. Install dplyr if necessary:

   install.packages("dplyr")

5. Run the script:

   source("run_analysis.R")

6. The script downloads and extracts the original dataset
   if it is not already available.

7. The final output is saved as tidy_data.txt.

## Analysis Steps

The script performs five main operations:

1. Merges the training and test datasets.
2. Extracts measurements containing mean() or std().
3. Replaces activity identifiers with descriptive labels.
4. Assigns descriptive names to measurement variables.
5. Calculates the average of each selected measurement
   for every subject and activity.

## Output

The final tidy dataset contains:

- 180 observations
- 68 variables
- 30 subjects
- 6 activities
- 66 averaged measurement variables

Each observation corresponds to one subject
performing one activity.

## Reading the Output

The output can be loaded into R using:

data <- read.table(
  "tidy_data.txt",
  header = TRUE,
  check.names = FALSE
)

View(data)
