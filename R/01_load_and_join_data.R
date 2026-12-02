# 01 - LOAD AND JOIN DATA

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

# examine missing values
missing_data <- function(data) {
  data.frame(
    variable = names(data),
    missing_count = colSums(is.na(data))
  ) %>%
    arrange(desc(missing_count))
}

details_missing <- missing_data(details)
fatalities_missing <- missing_data(fatalities)
locations_missing <- missing_data(locations)

# display the 10 variables with the most missing values
head(details_missing, 10)
head(fatalities_missing, 10)
head(locations_missing, 10)

# investigate missing values by event type

## tornado 
details %>% 
  group_by(EVENT_TYPE) %>%
  summarise(
    total_events = n(),
    tornado_records = sum(!is.na(TOR_F_SCALE)),
    .groups = "drop"
  ) %>%
  filter(tornado_records > 0) %>%
  arrange(desc(tornado_records))

## flood
details %>% 
  group_by(EVENT_TYPE) %>%
  summarise(
    total_events = n(),
    flood_records = sum(!is.na(FLOOD_CAUSE)),
    .groups = "drop"
  ) %>%
  filter(flood_records > 0) %>%
  arrange(desc(flood_records))

## magnitude
details %>% 
  group_by(EVENT_TYPE) %>%
  summarise(
    total_events = n(),
    magnitude_records = sum(!is.na(MAGNITUDE)),
    .groups = "drop"
  ) %>%
  filter(magnitude_records > 0) %>%
  arrange(desc(magnitude_records))

# convert damage values to numeric dollars
convert_damage <- function(x) {
  multiplier <- case_when(
    grepl("K$", x) ~ 1000,
    grepl("M$", x) ~ 1000000,
    grepl("B$", x) ~ 1000000000,
    TRUE ~ NA_real_
  )
  amount <- as.numeric(sub("[KMB]$", "", x))
  amount * multiplier
}

# create numeric damage columns
details <- details %>%
  mutate(
    PROPERTY_DAMAGE_DOLLARS = convert_damage(DAMAGE_PROPERTY),
    CROP_DAMAGE_DOLLARS = convert_damage(DAMAGE_CROPS)
  )

# save the processed details dataset
write_csv(details, 
          "data/processed/StormEvents_details_processed.csv")

# examine converted values
details %>%
  select(
    DAMAGE_PROPERTY,
    PROPERTY_DAMAGE_DOLLARS,
    DAMAGE_CROPS,
    CROP_DAMAGE_DOLLARS
  ) %>%
  head(15)

# join the three NOAA datasets by EVENT_ID
joined_data <- details %>%
  left_join(locations, by = "EVENT_ID") %>%
  left_join(fatalities, by = "EVENT_ID")

# check the joined dataset
dim(joined_data)

# save the joined data to a new CSV file
output_file <- file.path("data/processed", 
                         "StormEvents_joined_data.csv")
write_csv(joined_data, output_file)

message("Joined data saved to: ", output_file)

# confirm the file was created
file.exists(output_file)

# view the first six rows of the joined data
print(head(joined_data))

