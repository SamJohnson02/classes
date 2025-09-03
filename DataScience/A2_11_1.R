library(tidyverse)
library(janitor)
library(ggthemes)
library(knitr)

#import the data and change the date format
squirrel_Data <- 
  read_csv("Data Science/2018_Central_Park_Squirrel_Census_-_Squirrel_Data_20241112.csv",
             col_types = cols(Date = col_date(format = "%m%d%Y")))

squirrel_Data |> 
  glimpse()

#clean names
squirrel_Data <- squirrel_Data |> 
  clean_names()

#remove extra cols
squirrel_Data <- squirrel_Data |> 
  select(-x, -y)

#rename
squirrel_Data <- squirrel_Data |> 
  mutate(
    running_yes_no = 
      case_when(
        running == TRUE ~ "Yes",
        running == FALSE ~ "No",
        .default = "Missing"
      )
  )

squirrel_Data |> 
  tabyl(chasing_yes_no)

squirrel_Data <- squirrel_Data |> 
  mutate(
    chasing_yes_no = 
      case_when(
        chasing == TRUE ~ "Yes",
        chasing == FALSE ~ "No",
        .default = "Missing"
      )
  )

squirrel_Data <- squirrel_Data |> 
  mutate(
    climbing_yes_no = 
      case_when(
        climbing == TRUE ~ "Yes",
        climbing == FALSE ~ "No",
        .default = "Missing"
      )
  )

squirrel_Data <- squirrel_Data |> 
  mutate(
    eating_yes_no = 
      case_when(
        eating == TRUE ~ "Yes",
        eating == FALSE ~ "No",
        .default = "Missing"
      )
  )

# Extract the day from the date field

squirrel_Data <- squirrel_Data |> 
  mutate(day = format(date, format = "%d"))

squirrel_Data |> 
  glimpse()

# PART 1
#Part 1, chart 1
squirrel_mean <- squirrel_Data |> 
  group_by(day) |> 
  tally() |> 
  summarise(mean_val = mean(n))

squirrel_Data |> 
  group_by(day) |> 
  tally() |> 
  mutate(day = as.integer(day)) |> 
  ggplot(aes(x = day, y = n)) +
  geom_line(color = "black", linewidth = 2) +
  geom_hline(yintercept = squirrel_mean$mean_val, size = 2, color = "coral2") +
  geom_point(size = 5, color = "coral2") +
  labs(title = "Squirrels Seen Each Day", x = "Day", y = "Number of Records")

# Part 1, chart 2
squirrel_Data |> 
  filter(running_yes_no == "Yes") |> 
  group_by(day) |> 
  tally() |> 
  ggplot(aes(x = day, y = n)) +
  geom_bar(stat = "identity", color = "red", fill = "black") +
  coord_flip() +
  theme_clean() +
  labs(title = "Squirrels seen running each day", x = "Day", y = "Number of Records")
  
# Part 1, chart 3
squirrel_Data |> 
  group_by(shift) |> 
  tally() |> 
  ggplot(aes(x = shift, y = n)) +
  geom_bar(stat = "identity", fill = "red", color = "black") +
  theme_dark() +
  labs(title = "Squirrels seen AM vs PM", x = "Time of Day", y = "Number of Records")








