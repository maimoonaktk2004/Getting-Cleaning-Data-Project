# Load training data
train_subject <- read.table("data/UCI HAR Dataset/train/subject_train.txt")
train_activity <- read.table("data/UCI HAR Dataset/train/y_train.txt")
train_data <- read.table("data/UCI HAR Dataset/train/X_train.txt")

# Load test data
test_subject <- read.table("data/UCI HAR Dataset/test/subject_test.txt")
test_activity <- read.table("data/UCI HAR Dataset/test/y_test.txt")
test_data <- read.table("data/UCI HAR Dataset/test/X_test.txt")

# Check dimensions
dim(train_data)
dim(test_data)
dim(train_subject)
dim(test_subject)
dim(train_activity)
dim(test_activity)

# Load feature names
features <- read.table(
  "data/UCI HAR Dataset/features.txt",
  stringsAsFactors = FALSE
)

# Select features containing mean() or std()
selected_features <- grep("mean\\(\\)|std\\(\\)", features$V2)

# Get names of selected features
selected_feature_names <- features$V2[selected_features]

# Select mean and standard deviation measurements
train_selected <- train_data[, selected_features]
test_selected <- test_data[, selected_features]

# Merge training and test measurements
merged_data <- rbind(train_selected, test_selected)

# Merge subject IDs
subject <- rbind(train_subject, test_subject)

# Merge activity IDs
activity <- rbind(train_activity, test_activity)

# Load activity labels
activity_labels <- read.table(
  "data/UCI HAR Dataset/activity_labels.txt",
  stringsAsFactors = FALSE
)

# Convert activity numbers to descriptive activity names
activity_names <- activity_labels$V2[activity$V1]

# Set descriptive names
colnames(merged_data) <- selected_feature_names

# Add subject and activity columns
final_data <- cbind(
  subject = subject$V1,
  activity = activity_names,
  merged_data
)

# Load dplyr
library(dplyr)

# Create the independent tidy dataset
tidy_data <- final_data %>%
  group_by(subject, activity) %>%
  summarise(
    across(where(is.numeric), mean),
    .groups = "drop"
  )

# Check the tidy dataset
dim(tidy_data)
head(tidy_data)
# Write the tidy dataset to a text file
write.table(
  tidy_data,
  "tidy_data.txt",
  row.names = FALSE
)