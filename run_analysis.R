library(dplyr)

# download/unzip once
url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
if (!dir.exists("UCI HAR Dataset")) {
  download.file(url, "UCI_HAR_Dataset.zip", mode = "wb")
  unzip("UCI_HAR_Dataset.zip")
}

# read metadata
features <- read.table("UCI HAR Dataset/features.txt", stringsAsFactors = FALSE)
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt", stringsAsFactors = FALSE)

read_split <- function(split) {
  x <- read.table(paste0("UCI HAR Dataset/", split, "/X_", split, ".txt"))
  y <- read.table(paste0("UCI HAR Dataset/", split, "/y_", split, ".txt"), col.names = "activity")
  subject <- read.table(paste0("UCI HAR Dataset/", split, "/subject_", split, ".txt"), col.names = "subject")
  
  bind_cols(subject, y, x) %>%
    setNames(c("subject", "activity", features$V2))
}

data <- bind_rows(read_split("train"), read_split("test"))

tidy <- data %>%
  select(subject, activity, matches("mean\\(\\)|std\\(\\)")) %>%
  mutate(activity = factor(activity,
                           levels = activity_labels$V1,
                           labels = activity_labels$V2)) %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop") %>%
  arrange(subject, activity)

write.table(tidy, "tidy_data.txt", row.names = FALSE, quote = FALSE)