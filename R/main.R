# NOAA Storm Events Analysis
# DSA 515 - Final Project
# Tina Or

# MAIN R FILE
# Run the complete project workflow

# Clear the environment before running
rm(list = ls())

# Step 1: Load, clean, and join the NOAA data
source("R/01_load_and_join_data.R")

# Step 2: Perform exploratory data analysis and create figures
source("R/02_exploratory_data_analysis.R")