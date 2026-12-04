# DAT511 - NOAA Storm Events Analysis

## Project Overview
This project analyzes data from the National Oceanic and Atmospheric Administration (NOAA) Storm Events Database during January-August 2026. The goal is to explore patterns in U.S. storm events and examine their impacts on public health, geographic areas, and the economy. The analysis was completed using R and RStudio as part of the DAT 511 final project. 

## Data Sources
The project uses three datasets from NOAA's Storm Events database for 2026:
- **Details**: Contains information about individual storm events.
- **Fatalities**: Contains information about fatalities associated with storm events.
- **Locations**: Contains location information associated with storm events.

## Repository Structure
```text
DAT511-NOAA_Storm_Events_Analysis/
├── DAT511-NOAA_Storm_Events_Analysis.Rproj
├── data/
│   ├── raw/
│   │   ├── StormEvents_details-ftp_v1.0_d2026_c20261119.csv
│   │   ├── StormEvents_fatalities-ftp_v1.0_d2026_c20261119.csv
│   │   └── StormEvents_locations-ftp_v1.0_d2026_c20261119.csv
│   └── processed/
│       ├── StormEvents_details-processed.csv
│       └── StormEvents_joined_data.csv
├── R/
│   ├── 01_load_and_join_data.R
│   ├── 02_exploratory_analysis.R
│   └── main.R
├── figures/
│   ├── top_10_event_types.png
│   ├── top_10_health_impact.png
│   ├── states_heatmap.png
│   ├── months_heatmap.png
│   └── combined_economic_impact.png
├── NOAA_Storm_Analysis.html
├── NOAA_Storm_Analysis.Rmd
└── README.md
```
## Requirements
The project uses R and the following packages:
* dplyr
* readr
* ggplot2
* patchwork
* tidyr
* scales

## Reproducing the Analysis
1. Clone or download this repository.
2. Open `DAT511-NOAA_Storm_Events_Analysis.Rproj` in RStudio.
3. Ensure the required packages are installed.
4. Open the R Markdown file.
5. Knit the document to generate the complete analysis report.

The R Markdown document loads the original CSV files from `data/raw`, performs the data processing, conducts the analysis, and generates the figures. This allows the analysis to be reproduced from the original data. 

The `main.R` file can also be used to run the separate R scripts in the R folder.

## Analysis and Results
The analysis examines storm event frequency, population health impacts, geographic distribution, monthly patterns, and economic damage. Visualizations are included in the R Markdown report to present the findings. The report also explains the data processing methods, analytical approach, and results.

## Limitations
The analysis covers January through August 2026 rather than the entire calendar year. Therefore, the results represent the available eight-month period and may not reflect patterns across a complete year. Moreover, the analysis relies on information recorded in the NOAA Storm Events Database. Missing or unreported values may affect some findings.
