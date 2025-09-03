#load the libraries
library(readr)
library(janitor)
library(tidyverse)

#get the data
EV_Data <- read_csv("Data Science/Electric_Vehicle_Population_Data.csv")
View(EV_Data)

# glimpse the data
EV_Data |> 
  glimpse()

# clean the data
EV_Data <- EV_Data |> 
  clean_names()

# select only two columns and get the summary statistics for these two columns. Check the range of values, any NA's
EV_Data |> 
  select(electric_range, base_msrp) |> 
  summary()

# count the vehicles where the reported MSRP is 0 as that seems like missing data for this variable
EV_Data |> 
  filter(base_msrp == 0) |> 
  tally()

# count the vehicles where the reported electric range is 0 as that seems like missing data
EV_Data |> 
  filter(electric_range == 0) |> 
  tally()

# filter vehicles with electric range 0 and for the rest find the mean range for each make. 
EV_Data |> 
  filter(electric_range > 0) |> 
  group_by(make) |> 
  summarise(meanRange = mean(electric_range, na.rm = TRUE)) |> 
  ungroup()

# filter vehicles with electric range 0 and for the rest find the mean range for each make and model. 
EV_Data |> 
  filter(electric_range > 0) |> 
  group_by(make, model) |> 
  summarise(meanRange = mean(electric_range, na.rm = TRUE)) |> 
  arrange(meanRange, .by_group = TRUE) |> 
  ungroup()

# What is the mean range for vehicles for each Type of Vehicle (electric_vehicle_type)
EV_Data |> 
  filter(electric_range > 0) |> 
  group_by(electric_vehicle_type) |> 
  summarise(meanRange = mean(electric_range, na.rm = TRUE), count = n()) |> 
  arrange(meanRange, .by_group = TRUE) |> 
  ungroup()

# let's break this down further by looking at each make within the vehicle type
EV_Data |> 
  filter(electric_range > 0) |> 
  group_by(electric_vehicle_type, make) |> 
  summarise(meanRange = mean(electric_range, na.rm = TRUE), count = n()) |> 
  arrange(meanRange, .by_group = TRUE) |> 
  ungroup()

# here we are looking primarily at each make and then within each make we are looking into vehicle type. 
EV_Data |> 
  filter(electric_range > 0) |> 
  group_by(make, electric_vehicle_type) |> 
  summarise(meanRange = mean(electric_range, na.rm = TRUE), count = n()) |> 
  arrange(meanRange, .by_group = TRUE) |> 
  ungroup()


# How many vehicles are in each category of clean_alternative_fuel_vehicle_cafv_eligibility
EV_Data |> 
  group_by(clean_alternative_fuel_vehicle_cafv_eligibility) |> 
  summarise(NumberOfRecords = n()) |> 
  arrange(count, .by_group = TRUE) |> 
  ungroup()

# breaking this down within each make
EV_Data |> 
  group_by(make,clean_alternative_fuel_vehicle_cafv_eligibility) |> 
  summarise(NumberOfRecords = n()) |> 
  arrange(count, .by_group = TRUE) |> 
  ungroup()

EV_Data <- EV_Data |> 
  mutate(date_created = paste0(model_year, "/", "1", "/", "1"))

EV_Data <- EV_Data |> 
  mutate(date_created = ymd(date_created))

EV_Data |> 
  glimpse()

# plot the trend in mean electric range over time
EV_Data |> 
  filter(!is.na(model_year)) |>
  group_by(model_year) |>
  mutate(mean_range = mean(electric_range, na.rm = TRUE)) |>
  ungroup() |> 
  ggplot(aes(x = date_created, y = mean_range)) +
  geom_line(color = "red4", linewidth = 1) +
  labs(
    title = "Trend in Mean Electric Vehicle Range Over Time",
    caption = "Source: EV Data",
    x = "Date Recorded",
    y = "Mean Electric Range (miles)"
  ) + 
  theme_minimal() +
  scale_y_continuous()


# 1: the amount of plug-in hybrids in each city
EV_Data |> 
  filter(!is.na(state) & !is.na(city)) |> 
  filter(electric_vehicle_type == "Plug-in Hybrid Electric Vehicle (PHEV)") |>
  group_by(state, city) |> 
  summarise(NumberOfRecords = n()) |> 
  arrange(desc(NumberOfRecords), .by_group = TRUE) |> 
  ungroup()

# 2: the amount of battery electric vehicles in each city
EV_Data |> 
  filter(!is.na(state) & !is.na(city)) |> 
  filter(electric_vehicle_type == "Battery Electric Vehicle (BEV)") |>
  group_by(state, city) |> 
  summarise(NumberOfRecords = n()) |> 
  arrange(desc(NumberOfRecords), .by_group = TRUE) |> 
  ungroup()

# 3: the amount of records for each year for each make
EV_Data |> 
  filter(!is.na(make) & !is.na(model_year)) |>
  group_by(model_year, make) |>
  summarise(NumberOfRecords = n()) |>
  arrange(desc(model_year), .by_group = TRUE) |>
  ungroup()

# 4: The amount of model 3's each year
EV_Data |> 
  filter(model == "MODEL 3") |>
  group_by(model_year) |> 
  summarise(NumberOfRecords = n()) |> 
  arrange(NumberOfRecords) |> 
  ungroup()  

# Histogram of The amount of model 3's each year
EV_Data |> 
  filter(model == "MODEL 3") |>
  group_by(model_year) |> 
  summarise(NumberOfRecords = n()) |> 
  arrange(NumberOfRecords) |> 
  ungroup()  |> 
  ggplot(aes(x = model_year, y = NumberOfRecords, fill = model_year)) +
  geom_col(color = "black") +  # Create the bar chart and outline the bars with black
  labs(
    title = "Models 3's sold each year",
    x = "Year",
    y = "Number of Tesla Model 3's Sold",
    caption = "Source: Air Quality Dataset"
  ) +
  theme_minimal() +  # Use the economist theme
  scale_y_continuous(breaks = seq(0, 10000, 1000)) 


# scatter plot of MSRP and Range. Outlier removed.
EV_Data |> 
  mutate(model_year = as.character(model_year)) |> # convert to character data type temporarily
  filter(!is.na(base_msrp) & !is.na(electric_range) & base_msrp < 500000 & base_msrp != 0) |> 
  ggplot(aes(x = base_msrp, y = electric_range, color = model_year)) + 
  geom_point() +
  labs(
    title = "Relationship between base MSRP and Electric Range",
    caption = "Source: EV Data",
    x = "Base MSRP",
    y = "Electric Range"
  ) + 
  theme_minimal() +
  scale_y_continuous(breaks = seq(0, 300, 20)) +
  scale_x_continuous(breaks = seq(0, 200000, 20000))


# plot the trend in mean electric range over time
EV_Data |> 
  filter(!is.na(model_year)) |>
  group_by(model_year) |>
  summarise(numberOfRecords = n()) |> 
  ungroup() |> 
  ggplot(aes(x = model_year, y = numberOfRecords)) +
  geom_line(color = "red4", linewidth = 1) +
  labs(
    title = "Vehicles sold Over Time",
    caption = "Source: EV Data",
    x = "Model Year",
    y = "Number of sales"
  ) + 
  theme_minimal() +
  scale_y_continuous()


















