# DAT511 - NOAA Storm Events Analysis

## Project Overview
This project analyzes data from the National Oceanic and Atmospheric Administration (NOAA) Storm Events Database. 
The purpose of the project is to explore severe weather events, examine patterns in storm occurrences and impacts, and use data analysis
to investigate questions related to weather events and their effects.

## Data Sources
The project uses three datasets from NOAA's Storm Events database:
- **Details**: Contains information about individual storm events.
- **Fatalities**: Contains information about fatalities associated with storm events.
- **Locations**: Contains location information associated with storm events.

The project uses the 2026 datasets downloaded from NOAA.

## Repository Structure
```text
DAT511-NOAA_Storm_Events_Analysis/
├── .gitignore
├── DAT511-NOAA_Storm_Events_Analysis.Rproj
├── data/
│   ├── raw/
│   │   ├── StormEvents_details-ftp_v1.0_d2026_c20261119.csv
│   │   ├── StormEvents_fatalities-ftp_v1.0_d2026_c20261119.csv
│   │   └── StormEvents_locations-ftp_v1.0_d2026_c20261119.csv
│   └── processed/
│       └── StormEvents_joined_data.csv
├── R/
│   └── 01_load_and_join_data.R
└── figures/
├── README.md
```

## Reproducing the Analysis
1. Clone or download this repository.
2. Open `DAT511-NOAA_Storm_Events_Analysis.Rproj` in RStudio.
3. Open `R/01_load_and_join_data.R`.
4. Run the script.

The script checks for and installs required R packages if they are not already installed, loads the three NOAA datasets, joins
them using `EVENT_ID`, and exports the resulting dataset to `data/processed/StormEvents_joined_data.csv`.

## Tools and Packages
- R
- RStudio
- dplyr
- readr

