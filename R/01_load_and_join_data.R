# load and join data

# install required packages (if necessary)
required_packages <- c("dplyr", "readr")
for (package in required_packages) {
  if (!requireNamespace(package, quietly = TRUE)) {
    install.packages(package)
  }
}

# load required packages
library(dplyr)
library(readr)

# define the folder path
folder_path <- "data/raw"

# define file paths for the unzipped CSV files
details_file <- file.path(folder_path, 
                          "StormEvents_details-ftp_v1.0_d2026_c20261119.csv")

fatalities_file <- file.path(folder_path,
                             "StormEvents_fatalities-ftp_v1.0_d2026_c20261119.csv")

locations_file <- file.path(folder_path,
                            "StormEvents_locations-ftp_v1.0_d2026_c20261119.csv")

# load the CSV into R
details <- read_csv(details_file)
fatalities <- read_csv(fatalities_file)
locations <- read_csv(locations_file)

# check the data
dim(details)
dim(fatalities)
dim(locations)

# join the three NOAA datasets by EVENT_ID
joined_data <- details %>%
  left_join(locations, by = "EVENT_ID") %>%
  left_join(fatalities, by = "EVENT_ID")


# save the joined data to a new CSV file
output_file <- file.path("data/processed", 
                         "StormEvents_joined_data.csv")
write_csv(joined_data, output_file)

message("Joined data saved to: ", output_file)

# view the first six rows of the joined data
print(head(joined_data))

