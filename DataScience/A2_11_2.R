library(tidyverse)
library(janitor)
library(ggthemes)
library(knitr)

# import Data
project_Data <- read_csv("Data Science/Active_Construction_Projects_20241112.csv", 
                         col_types = cols(`Construction Start Date` = col_date(format = "%Y-%m-%d"), 
                                          `Construction Completion Date (Estimated)` = col_date(format = "%Y-%m-%d")))

project_Data |> 
  View()


project_Data |> 
  glimpse()

project_Data <- project_Data |> 
  clean_names()

project_Data <- project_Data |> 
  mutate(number_of_days = 
           difftime(construction_completion_date_estimated, construction_start_date, units = "days"))

project_Data <- project_Data |> 
  mutate(number_of_days = as.integer(number_of_days))

#Histogram
hist(project_Data$number_of_days)

project_Data |> 
  filter(number_of_days >= 0) |> 
  ggplot(aes(x = number_of_days)) +
  geom_histogram(binwidth = 25, color = "black", fill = "red") +
  labs(title = "Count for the Number of days", x = "Number of Days", y = "Number or records") +
  theme_bw()

#Bar Chart
project_Data |> 
  group_by(county) |> 
  filter(number_of_days >= 0) |> 
  summarize(maxNumberOfDays = max(number_of_days)) |> 
  ggplot(aes(x = county, y = maxNumberOfDays)) +
  geom_bar(stat = "identity", color = "red") +
  labs(title = "Longest Time to Complete a Project for each County",
       x = "County", y = "Number of Day") +
  theme_clean()

#Scatter Plot
project_Data |> 
  group_by(architect) |> 
  filter(number_of_days >= 0, project_budget >= 0) |> 
  ggplot(aes(x = as.integer(number_of_days), y = as.integer(project_budget), color = architect)) +
  geom_point(size = 2) +
  labs(title = "Number of Days and Budget for each Project", x = "Number of Days", y = "Budget") +
  theme_minimal()

#Line Chart
project_Data |> 
  filter(institution == "City College of New York") |> 
  ggplot(aes(x = ymd(construction_start_date), y = as.integer(project_budget))) +
  geom_line(size = 2, color = "red") +
  geom_point(size = 4, color = "black") +
  labs(title = "City College of New York Budget over Time", x = "Construction Start Date",
       y = "Budget") +
  theme_excel()

project_Data |> 
  tabyl(institution)





