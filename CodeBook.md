# CodeBook

## Overview
This code book describes the variables, data, and transformations used to create the tidy dataset.

## Source Data
The dataset originates from the UCI Human Activity Recognition Using Smartphones Dataset.

## Variables

### Identifiers
- `subject`: ID of the participant (1–30)  
- `activity`: Type of activity performed  

### Activities
- WALKING  
- WALKING_UPSTAIRS  
- WALKING_DOWNSTAIRS  
- SITTING  
- STANDING  
- LAYING  

### Measurements
The dataset includes averaged values of measurements that were originally signals from accelerometer and gyroscope sensors.

Variables include:
- Time-domain signals: `timeBodyAccelerometer`, `timeBodyGyroscope`, etc.  
- Frequency-domain signals: `frequencyBodyAccelerometer`, etc.  

Each variable represents the **mean of the original measurements** for each subject and activity.

## Transformations
1. Merged training and test datasets  
2. Selected only mean() and std() features  
3. Replaced activity IDs with descriptive names  
4. Cleaned variable names for readability  
5. Grouped by subject and activity  
6. Computed the average of each variable  

## Final Dataset
- One row per subject per activity  
- All values are averages  
