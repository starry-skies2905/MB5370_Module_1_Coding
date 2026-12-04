## Prepare your workspace

# Load tidyverse and palmerpenguins libraries
library(tidyverse)
library(palmerpenguins)
library(ggplot2)

##Prompt for a multi-variable scatter plot

# Create a ggplot scatter plot using the penguins dataset
# Plot bill_length_mm on the x-axis and bill_depth_mm on the y-axis
# Color points by species and use geom_point with size 3
# Add a minimal theme and clean labels
penguins_plot <- ggplot(penguins, aes(x = bill_length_mm, y = bill_depth_mm, color = species)) +
  geom_point(size = 3) +
  theme_minimal() +
  labs(x = "Bill Length (mm)", y = "Bill Depth (mm)", title = "Penguin Bill Dimensions")
penguins_plot

## Open-ended comparative plotting
#[Your turn: Write 3-4 descriptive lines here explaining your choice]
#Next, hit Enter, let Copilot predict the ggplot pipeline, and press Tab to accept

## Option A (Distribution Check)

# Create a ggplot boxplot using the penguins dataset
# Plot species on the x-axis and flipper_length
# Facet by island  and fill boxes by species using a custom palette: Adelie = orange, Chinstrap = purple, Gentoo = green
# Add a minimal theme and clear axis labels with the title "Penguin Flipper Length by Species and Island"
penguins_boxplot <- ggplot(penguins, aes(x = species, y = flipper_length_mm, fill = species)) +
  geom_boxplot() + 
  facet_wrap(~ island) +
  scale_fill_manual(values = c("Adelie" = "orange", "Chinstrap" = "purple", "Gentoo" = "green")) +
  theme_minimal() +
  labs(x = "Species", y = "Flipper Length (mm)", title = "Penguin Flipper Length by Species and Island")
penguins_boxplot

## Option B (Biomass Correlation)

# Create a ggplot scatter plot using the penguins dataset
# Plot flipper_length_mm on the x-axis and body_mass_g on the y-axis, coloring points by species
# Use geom_point with size 3 and add a separate linear regression line for each species using geom_smooth with method = "lm"
# Add a minimal theme and clear axis labels with the title "Penguin Body Mass and Flipper Length"
penguins_plot <- ggplot(penguins, aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm", se = FALSE) +
  theme_minimal() +
  labs(x = "Flipper Length (mm)", y = "Body Mass (g)", title = "Penguin Body Mass and Flipper Length")
penguins_plot

iris_data <- iris
ggplot(iris_data, aes(x = Sepal.Length, y = Sepal.Width, color = Species)) +   geom_point()

## Base R: if and else
# Simple Example: Checking Sea Surface Temperature (SSt)
sst <-30.2

if (sst > 29.5) {
  print("Warning: Marine heatwave threshold exceeded!")
} else {
  print ("SST remains within baseline parameters.")
}

## if_else()
# Sample coral data
coral_monitoring <- tibble(
  site = c("Site_A","Site_B", "Site_C"),
  depth_m = c(12, 35, 8)
)

# Classify depth using if_else
coral_monitoring <- coral_monitoring %>%
  mutate(zone = if_else(depth_m > 30, "Deep Reef", "Shallow Reef"))

coral_monitoring

#Task: Finding out what mutate and >%> do
?mutate
help("%>%", package = "magrittr")

## case_when()
coral_monitoring <- coral_monitoring %>%
  mutate(reef_category = case_when(
    depth_m < 10 ~ "Lagoon / Flats",
    depth_m <= 30 ~ "Crest / Slope",
    depth_m > 30 ~ "Mesophotic / Deep",
    TRUE ~ "Unclassified" # Catch-all remainder
  ))

#Task: Environmental stress classification
marine_stations <- tibble(
  salinity = c(35, 28, 32, 12)
)

# Classify each station by salinity
marine_stations <- marine_stations %>%
  mutate(environment_type = case_when(
    salinity < 15 ~ "Estuarine",
    salinity <= 30 ~ "Brackish",
    salinity > 30 ~ "Marine",
    TRUE ~ "Unclassified"
  ))

marine_stations
str(marine_stations)

## Base R: for-loops
# Classic loop anatomy 
for (year in 2020:2024) {
  print(paste("Processing climate data for year:", year))
}

# Loop across index seuences 
transect_lengths <-c(50, 100, 25, 75)

for(i in seq_along(transect_lengths)) {
  print(paste("Transect number", i, "measures", transect_lengths[i], "meters"))
}

## Using a standard for-loop
site_areas <- c(144, 400, 625)
results <- numeric(length(site_areas)) #Must build an empty container first

for (i in seq_along(site_areas)) {
  results[i] <- sqrt(site_areas[i])
}

## Using the purr equivalent
library(purrr)
# Map directly and define your expected output type explicitly
mapped_results <- map_dbl(site_areas, sqrt)

mapped_results


# Iterate a summary function over split lists of data 
iris %>%
  split(.$Species) %>%
  map(~ summary(.x))

# Task using chattr:

fish_counts <- list(
  trout = c(12, 15, 18, 14),
  salmon = c(20, 25, 22, 28),
  bass = c(8, 10, 12, 9)
)

mean_counts_loop <- numeric(length(fish_counts))

for (i in seq_along(fish_counts)) {
  mean_counts_loop[i] <- mean(fish_counts[[i]])
}

names(mean_counts_loop) <- names(fish_counts)

mean_counts_loop

## Function construction blueprint
# Function definition
calculate_coral_mortality <- function(initial_count, surviving_count) {
  
  # Logic safety switch using our conditional tools!
  if (initial_count <= 0) {
    stop("Initial count must be greater than zero.")
  }
  
  mortality_rate <- (initial_count - surviving_count) / initial_count
  return(mortality_rate)
}

# Utilizing your custom function
calculate_coral_mortality(initial_count = 120, surviving_count = 84)

## Student Exercise 4: Custom Function Construction Task
# Convert Celsius to Fahrenheit
convert_temp_c_to_f <- function(temp_c) {
  
  # Reject temperatures below absolute zero
  if (temp_c < -273.15) {
    stop("Temperature cannot be below absolute zero (-273.15°C).")
  }
  
  temp_f <- (temp_c * 9 / 5) + 32
  return(temp_f)
}

convert_temp_c_to_f(25)

convert_temp_c_to_f(-300)

## Challenge 1: Nested Multi-Vector Iteration
# Raw survey counts and matching scaling factors
counts <- c(15, 24, 8, 42)
factors <- c(1.2, 0.8, 2.5, 1.1)

# Multiply each matching pair
scaled_abundance <- map2_dbl(
  counts,
  factors,
  function(count, factor) count * factor
)

# Display the result
scaled_abundance

## Challenge 2: The Robust Data Wrangling Pipeline Function

library(dplyr)

# Define the cleaning and classification function
clean_and_classify_survey <- function(data, column_name, threshold) {
  
  # Check that the specified column exists
  if (!column_name %in% names(data)) {
    stop(
      paste0("Column '", column_name, "' was not found in the data."),
      call. = FALSE
    )
  }
  
  # Remove missing values and create the status column
  cleaned_data <- data %>%
    filter(!is.na(.data[[column_name]])) %>%
    mutate(
      status = if_else(
        .data[[column_name]] >= threshold,
        "High",
        "Low"
      )
    )
  
  return(cleaned_data)
}

# Create mock survey data with one missing value
survey_data <- tibble(
  site = c("Site_A", "Site_B", "Site_C", "Site_D"),
  fish_count = c(15, NA, 8, 42)
)

# Run the function and save its returned table
cleaned_survey <- clean_and_classify_survey(
  survey_data,
  column_name = "fish_count",
  threshold = 20
)

# Display the outcome
cleaned_survey