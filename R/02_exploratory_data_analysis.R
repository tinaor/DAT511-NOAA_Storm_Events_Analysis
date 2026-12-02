# 02 - EXPLORATORY DATA ANALYSIS

# install required packages (if necessary)
required_packages <- c("dplyr", "readr", "ggplot2",
                       "patchwork")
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

# load the original details dataset
details <- read_csv("data/processed/StormEvents_details_processed.csv",
                    show_col_types = FALSE)

# examine the frequency of each storm event type
event_type_summary <- details %>%
  count(EVENT_TYPE, name = "total_events", sort = TRUE)

print(event_type_summary, n = 10)

# create a summary of the 10 most frequent event types
top_10_events <- event_type_summary %>%
  slice_max(total_events, n = 10) %>%
  arrange(total_events)

# create a horizontal bar chart
event_type_plot <- ggplot(
    top_10_events,
    aes(x = total_events,
        y = reorder(EVENT_TYPE, total_events)
    )) +
    geom_col(fill = "lightblue") +
    labs(title = "Top 10 Most Frequent Storm Event Types in the United States",
         subtitle = "NOAA Storm Events Database, 2026",
         x = "Number of Events", y = "Storm Event Type"
    ) +
    theme_minimal()

print(event_type_plot)

ggsave("figures/top_10_event_types.png",
       plot = event_type_plot,
       width = 10,
       height = 7, 
       dpi = 300)

# QUESTION 1: Population Health Impact

# calculate total injuries and deaths by storm event type
health_impact <- details %>%
  group_by(EVENT_TYPE) %>%
  summarise(
    total_injuries = sum(INJURIES_DIRECT + INJURIES_INDIRECT,
                         na.rm = TRUE),
    total_deaths = sum(DEATHS_DIRECT + DEATHS_INDIRECT,
                       na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(desc(total_injuries + total_deaths))

print(health_impact)

# top 10 event types by total injuries
top_10_injuries <- health_impact %>%
  arrange(desc(total_injuries)) %>%
  slice_head(n = 10)

print(top_10_injuries)

# top 10 event types by total deaths
top_10_deaths <- health_impact %>%
  arrange(desc(total_deaths)) %>%
  slice_head(n = 10)

print(top_10_deaths)

# create two plots (one for injury and one for deaths) into one figure
injury_plot <- ggplot(
  top_10_injuries,
  aes(x = total_injuries,
      y = reorder(EVENT_TYPE, total_injuries)
  )) + 
  geom_col(fill = "goldenrod1") + 
  labs(title = "Top 10 Events by Injuries",
       x = "Total Injuries", y = "Event Type") +
  theme_minimal()

death_plot <- ggplot(
  top_10_deaths,
  aes(x = total_deaths,
      y = reorder(EVENT_TYPE, total_deaths)
  )) + 
  geom_col(fill = "indianred") + 
  labs(title = "Top 10 Events by Deaths",
       x = "Total Deaths", y = "Event Type") +
  theme_minimal()

health_impact_plot <- injury_plot + death_plot +
  plot_layout(ncol = 2) +
  plot_annotation(
    title = "Top 10 Storm Event Types by Population Health Impact",
    subtitle = "United States, 2026"
  )

print(health_impact_plot)

ggsave("figures/top_10_health_impact.png",
       plot = health_impact_plot,
       width = 14,
       height = 7,
       dpi = 300)

# QUESTION 2: Events by State

# count storm events by state and event type
state_event_summary <- details %>%
  group_by(STATE, EVENT_TYPE) %>%
  summarise(
    total_events = n(),
    .groups = "drop"
  )

print(state_event_summary)

# calculate total storm events by state
state_totals <- state_event_summary %>%
  group_by(STATE) %>%
  summarise(
    total_events = sum(total_events),
    .groups = "drop"
  ) %>%
  arrange(desc(total_events))

# identify top 10 most frequent event types
top_10_event_types <- event_type_summary %>%
  slice_head(n = 10)

# filter events for states heatmap
states_heatmap_data <- state_event_summary %>%
  filter(EVENT_TYPE %in% top_10_event_types$EVENT_TYPE)

# create a states heatmap
states_heatmap <- ggplot(
  states_heatmap_data,
  aes(x = STATE,
      y = reorder(EVENT_TYPE, total_events),
      fill = total_events)
) + 
  geom_tile(color = "white") +
  scale_fill_gradient(low = "plum1",
                      high = "darkred",
                      name = "Total Events") +
  labs(title = "Storm Event Distribution Across the United States in 2026",
       subtitle = "Top 10 event frequencies by state, descending order",
       x = "State", y = "Event Type") + 
  theme_minimal() +
  theme(axis.text.x = element_text(
                            angle = 45,
                            hjust = 1, 
                            size = 6
        ),
        axis.text.y = element_text(size = 10)
  )

print(states_heatmap)

ggsave("figures/states_heatmap.png",
       plot = states_heatmap, 
       width = 14,
       height = 5, 
       dpi = 300)

# QUESTION 3: Events by Month

# count the number of events for each event type in each month
monthly_event_summary <- details %>%
  group_by(MONTH_NAME, EVENT_TYPE) %>%
  summarise(
    total_events = n(),
    .groups = "drop"
  )

monthly_event_summary <- monthly_event_summary %>% 
  mutate(
    MONTH_NAME = factor(MONTH_NAME,
                        levels = month.name)
  ) %>%
  arrange(MONTH_NAME)

print(monthly_event_summary, n = 30)

# filter events for months heatmap
monthly_heatmap_data <- monthly_event_summary %>%
  filter(EVENT_TYPE %in% top_10_event_types$EVENT_TYPE)

print(monthly_heatmap_data, n = 30)

# create a months heatmap
months_heatmap <- ggplot(
  monthly_heatmap_data,
  aes(x = MONTH_NAME,
      y = reorder(EVENT_TYPE, total_events),
      fill = total_events)
) + 
  geom_tile(color = "white") +
  scale_fill_gradient(low = "plum1",
                      high = "darkred",
                      name = "Total Events") +
  labs(title = "Monthly Distribution of the Top 10 Storm Event Types",
       subtitle = "Event frequency by month (descending order), United States, 2026",
       x = "Month", y = "Event Type") + 
  theme_minimal() +
  theme(axis.text.x = element_text(
    angle = 45,
    hjust = 1
  ),
  axis.text.y = element_text(size = 9)
  )

print(months_heatmap)

ggsave("figures/months_heatmap.png",
       plot = months_heatmap, 
       width = 12,
       height = 7, 
       dpi = 300)

# QUESTION 4: Greatest Economic Damage
# Which types of storm events cause the greatest economic damage
# in the United States?

# calculate property and crop damage by event type
economic_impact <- details %>%
  group_by(EVENT_TYPE) %>%
  summarise(
    total_property_damage = sum(PROPERTY_DAMAGE_DOLLARS, na.rm = TRUE),
    total_crop_damage = sum(CROP_DAMAGE_DOLLARS, na.rm = TRUE),
    total_economic_damage = total_property_damage + total_crop_damage,
    .groups = "drop"
    ) %>%
  arrange(desc(total_economic_damage))

print(economic_impact)

# create a bar chart for just property damage
top_10_property_damage <- economic_impact %>%
  slice_max(order_by = total_property_damage,
            n = 10,
            with_ties = FALSE)

property_damage_plot <- ggplot(
  top_10_property_damage,
  aes(x = total_property_damage,
      y = reorder(EVENT_TYPE, total_property_damage))
) + 
  geom_col(fill = "dodgerblue2") +
  scale_x_continuous(labels = scales::label_dollar(
    scale = 1e-6, suffix = "M"
  )) +
  labs(title = "Top 10 Storm Event Types by Property Damage",
       x = "Property Damage", y = "Event Type") +
  theme_minimal()

# create a bar chart for just crop damage
top_10_crop_damage <- economic_impact %>%
  slice_max(order_by = total_crop_damage,
            n = 10,
            with_ties = FALSE)

crop_damage_plot <- ggplot(
  top_10_crop_damage,
  aes(x = total_crop_damage,
      y = reorder(EVENT_TYPE, total_crop_damage))
  ) + 
  geom_col(fill = "goldenrod2") +
  scale_x_continuous(labels = scales::label_dollar(
    scale = 1e-6, suffix = "M"
  )) +
  labs(title = "Top 10 Storm Event Types by Crop Damage",
       x = "Crop Damage", y = "Event Type") +
  theme_minimal()

# select the top 10 event types by total economic damage
top_10_economic <- economic_impact %>%
  slice_max(
    order_by = total_economic_damage,
    n = 10,
    with_ties = FALSE
  )

# prepare the top 10 economic impact data for visualization
economic_plot_data <- top_10_economic %>% 
  select(
    EVENT_TYPE,
    total_property_damage,
    total_crop_damage,
    total_economic_damage
  ) %>%
  tidyr::pivot_longer(
    cols = c(total_property_damage, total_crop_damage),
    names_to = "damage_type",
    values_to = "damage_amount"
  ) %>%
  mutate(
    damage_type = recode(
      damage_type,
      total_property_damage = "Property Damage",
      total_crop_damage = "Crop Damage"
    )
  )

# create a stacked bar chart of economic damage (combined total)
economic_impact_plot <- ggplot(
  economic_plot_data,
  aes(x = damage_amount,
      y = reorder(EVENT_TYPE, total_economic_damage),
      fill = damage_type)
) + 
  geom_col() +
  scale_x_continuous(labels = scales::label_dollar(
    scale = 1e-9, suffix = "B"
  )) +
  scale_fill_manual(
    values = c("Property Damage" = "dodgerblue2",
               "Crop Damage" = "goldenrod2")
  ) +
  labs(title = "Top 10 Storm Event Types by Economic Damage",
       subtitle = "Property and crop damage combined, descending",
       x = "Economic Damage", y = "Event Type",
       fill = "Damage Type") +
  theme_minimal()

# combine the three charts into one figure
combined_economic_plot <- (
  property_damage_plot + crop_damage_plot
  ) / economic_impact_plot +
  plot_layout(heights = c(1, 1.2)) +
  plot_annotation(title = "Economic Impact of Storm Events",
                  subtitle = "Property, crop, and combined damage across the U.S. in 2026")

print(combined_economic_plot)
  
ggsave("figures/combined_economic_impact.png",
       plot = combined_economic_plot,
       width = 16,
       height = 12,
       dpi = 300)
