# NOAA Storm Events Analysis
# DSA 515 - Final Project
# Tina Or

# MAIN R FILE
# Runs the complete project workflow

# clear the environment before running
rm(list = ls())

# install required packages (if necessary)
required_packages <- c("dplyr", "readr", "ggplot2", "patchwork",
                       "tidyr", "scales")

for (package in required_packages) {
  if (!requireNamespace(package, quietly = TRUE)) {
    install.packages(package)
  }
}

# load required packages
library(dplyr)
library(readr)
library(ggplot2)
library(patchwork)
library(tidyr)
library(scales)

# Step 1: Load, clean, and join the NOAA data
source("R/01_load_and_join_data.R")

# Step 2: Perform exploratory data analysis and create figures
source("R/02_exploratory_data_analysis.R")