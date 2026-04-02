# Getting and Cleaning Data Course Project

This repository contains the script `run_analysis.R`, which processes the UCI Human Activity Recognition Using Smartphones Dataset to produce a tidy dataset.

## Dataset
- Source: UCI Machine Learning Repository  
- Link: https://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones  

## Files Included
- `run_analysis.R` – script to clean and tidy the data  
- `tidy_data.txt` – final tidy dataset  
- `README.md` – project overview  
- `CodeBook.md` – description of variables and transformations  

## What the Script Does
1. Downloads and unzips the dataset if needed  
2. Merges training and test datasets  
3. Extracts mean() and std() measurements  
4. Applies descriptive activity names  
5. Labels variables with descriptive names  
6. Creates a tidy dataset with averages by subject and activity  
7. Exports the final dataset  

## Output
- 180 rows (30 subjects × 6 activities)  
- 68 columns (subject, activity, 66 measurements)  

## How to Run
```r
source("run_analysis.R")
```
