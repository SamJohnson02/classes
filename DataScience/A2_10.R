# load the libraries
library(readxl)
library(tidyverse)
library(janitor)
library(ggthemes)
library(knitr)

#import the data
art_Data <- read_excel("Data Science/Washington_s_State_Art_Collection_2024-07-15.xls")

# Glimpse the data 
art_Data |> 
  glimpse()

# clean names
art_Data <- art_Data |> 
  clean_names()

# Verify the changed column names
art_Data |> 
  glimpse()


# Only select the needed columns
art_Data <- art_Data |> 
  select(city, art_site, art_title, art_type, date_made, materials, id_number)


# Check for any duplicate records
# http://jenrichmond.rbind.io/post/digging-into-the-janitor-package/
art_Data |> 
  get_dupes() |> 
  View()


# Remove duplicates
art_Data <- art_Data |> 
  distinct() 

# Remove the extra quotes from art_title
# http://uc-r.github.io/regex
art_Data <- art_Data |> 
  mutate(art_title = gsub('["]', '', art_title)) #find and replace


# Check for date values that are unusual
#https://stringr.tidyverse.org/reference/str_length.html ././/./././/././
art_Data |> 
  filter(str_length(date_made) > 4) |> 
  View()


# Extract the year by getting the first four characters from the string
# https://stringr.tidyverse.org/reference/str_sub.html
art_Data <- art_Data |> 
  mutate(year_made = str_sub(date_made, 1, 4)) 

# Where it says Date (from Date Unknown), replace it with NA's
# https://dplyr.tidyverse.org/reference/na_if.html
art_Data <- art_Data |> 
  mutate(year_made = na_if(year_made, "Date")) 

# Treat the year_made column as a proper date data type
# https://lubridate.tidyverse.org/reference/ymd.html
art_Data |> 
  mutate(year_made = ymd(year_made, truncated = 2L))

# Get count and percentage
art_Data |> 
  tabyl(year_made)


# Task 1

# Using filter only show the number of records for the art type (art_type) of "Sculpture". 

art_Data |> 
  filter(art_type == "Sculpture") |> 
  tally()


# Task 2

# Only select the columns of city, art_title, and date_made. Using filter, only 
# show the records for the city of Aberdeen. 

art_Data |> 
  select(city, art_title, date_made) |> 
  filter(city == "Aberdeen") |> 
  tally()


# Task 3

# Using mutate and the function str_length, create a new column title_length that
# captures the number of characters in the title (art_title). 

art_Data <- art_Data |> 
  mutate(title_length = str_length(art_title))


# Task 4

# Find the number of art works held for each year (year_made) the work of art was made. 
# Sort on the number of records in descending order. (The column year_made was created in Part I above). 

art_Data |> 
  group_by(year_made) |> 
  summarise(numberOfRecords = n()) |> 
  arrange(desc(numberOfRecords)) |> 
  ungroup()


# Task 5

# Find number of art works of each material type (materials). Sort on the number of records in descending order.

art_Data |> 
  group_by(materials) |> 
  summarise(numberOfRecords = n()) |> 
  arrange(desc(numberOfRecords)) |> 
  ungroup()


# Task 6

# Find number of art works held for each art type (art_type). Sort on the number of records in descending order. 

art_Data |> 
  group_by(art_type) |> 
  summarise(numberOfRecords = n()) |> 
  arrange(desc(numberOfRecords)) |> 
  ungroup()


# Task 7

# Use mutate function to the R code in the above task so that percentage of records 
# can also be shown along with the number of records. 

art_Data |>
  group_by(art_type) |>
  summarize(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |>
  mutate(percentageOfRecords = (numberOfRecords / sum(numberOfRecords)))


# Task 8

# Similar to the bar chart that you have created in the previous assignment, create a bar chart
# that shows the total number of records for each art type (art_type).
# Use title, subtitle, caption and labels for the x-axis and y-axis appropriately. 

art_Data |> 
  group_by(art_type) |> 
  summarise(numberOfRecords = n()) |> 
  ggplot(aes(x = reorder(art_type, numberOfRecords), y = numberOfRecords)) +
  geom_bar(stat = "identity", fill = "coral") + 
  labs(title = "Number of Records for each Art Type", subtitle = "1930 - 2023", 
       caption = "from art_Data", x = "Art Type", y = "Number of Records") +
  coord_flip()


# Task 9 

# Similar to the line chart created in the previous assignment, create a line chart that shows
# the total number of art works for each of the years the art work was made (year_made).
# Which two decades seem to have been most popular? 

art_Data |> 
  group_by(year_made) |> 
  summarise(numberOfRecords = n()) |> 
  ggplot(aes(x = ymd(year_made, truncated = 2L), y = numberOfRecords)) +
  geom_point(stat = "identity", fill = "coral") + 
  geom_line(linetype = "solid", color = "blue") +
  labs(title = "Number of Records for each Year Made", subtitle = "1930 - 2023", 
       caption = "from art_Data", x = "Year Made", y = "Number of Records")


# Task 10

# In Task 3, you created a new column title_length. Using this column, title_length, 
# show the mean number of characters in the art title for each art type (art_type). 
# Also create a bar chart that shows this result. 


art_Data |> 
  group_by(art_type) |> 
  summarise(meanTitleLength = mean(title_length)) |> 
  ggplot(aes(x = reorder(art_type, meanTitleLength), y = meanTitleLength)) +
  geom_bar(stat = "identity", fill = "purple") +
  labs(Title = "Mean Title Length for each Art Type", subtitle = "1930 - 2023", 
       x = "Art Type", y = "Mean Title Length")


art_Data |> 
  glimpse()












