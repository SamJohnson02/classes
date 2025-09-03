# load the libraries
library(readr)
library(tidyverse)
library(janitor)
library(ggthemes)
library(knitr)

# Import the Data
rental_Data <- read_csv("Data Science/Active_Rental_Licenses.csv")


rental_Data |>
  glimpse()

rental_Data <- rental_Data |>
  clean_names()

rental_Data <- rental_Data |>
  select (license_number, milestone, issue_date, expiration_date, owner_name, owner_city, licensed_units, community_desc, short_term_rental)


# Check for any duplicate records
# http://jenrichmond.rbind.io/post/digging-into-the-janitor-package/
rental_Data |>
  get_dupes() |>
  View()


# Remove duplicates
rental_Data <- rental_Data |>
  distinct()

# https://bookdown.org/Tazinho/Tidyverse-Cookbook/dates-and-times.html
rental_Data <- rental_Data |>
  mutate(issue_date = ymd_hms(issue_date), expiration_date = ymd_hms(expiration_date))
  

rental_Data <- rental_Data |> 
  mutate(numberOfDays = difftime(expiration_date, issue_date, units = "days"))

rental_Data |> 
  glimpse()

rental_Data <- rental_Data |> 
  mutate(numberOfDays = as.integer(numberOfDays))

rental_Data |> 
  glimpse()

rental_Data <- rental_Data |>
  mutate(owner_city = str_to_title(owner_city))

rental_Data |> 
  glimpse()


rental_Data |>
  tabyl(milestone) |>
  kable() 


# Create a similar table by grouping on short term rental

rental_Data |> 
  tabyl(short_term_rental) |> 
  kable()

rental_Data |> 
  group_by(short_term_rental, owner_city) |> 
  tally()

rental_Data |> 
  group_by(short_term_rental, owner_city) |> 
  summarise(num = n())



rental_Data |>
  filter(short_term_rental == "Yes") |>
  group_by(owner_city) |>
  tally() |>
  arrange(desc(n))

# Extract Year from date
rental_Data <- rental_Data |> 
  mutate(year_issued = format(issue_date, format = "%Y"))

# Extract month
rental_Data <- rental_Data |> 
  mutate(month_issued = format(issue_date, format = "%m"))

# Extract Day 
rental_Data <- rental_Data |> 
  mutate(day_issued = format(issue_date, format = "%d"))

# https://lubridate.tidyverse.org/reference/day.html

# Extract day of week
rental_Data <- rental_Data |> 
  mutate(week_day_issued = wday(issue_date, label = TRUE))


rental_Data |> 
  glimpse()

#p3 example
rental_Data |> 
  group_by(week_day_issued) |> 
  summarise(
    meanNumberofDays = mean(numberOfDays, na.rm = TRUE),
    NumberOfApplications = n()
    ) |> 
  arrange(desc(meanNumberofDays)) |> 
  ungroup()

# Task 1

# Using group_by, summarize, and arrange, show the number of rental properties 
# by each community (community_desc). The number of records are being shown in descending order. 

rental_Data |> 
  group_by(community_desc) |> 
  summarise(numberOfRentalProps = n()) |> 
  arrange(desc(community_desc)) |> 
  ungroup()

# Task 2

# Modify the R code above to add a filter to remove any NA before grouping or any
# summarization is done. (Hint: if you were to use the following code, it will
# not include any rows of data that has NA values for the column community_desc. Notice the !is.na 

rental_Data |> 
  filter(!is.na(community_desc)) |> 
  group_by(community_desc) |> 
  summarise(numberOfRentalProps = n()) |> 
  arrange(desc(community_desc)) |> 
  ungroup()

# Task 3

# Create a bar chart that shows the above table. The chart should have appropriate
# title, subtitle, caption, labels for x-axis and y-axis as shown in the image below. 

rental_Data |> 
  filter(!is.na(community_desc)) |> 
  group_by(community_desc) |> 
  summarise(numberOfRentalProps = n()) |> 
  arrange(desc(community_desc)) |> 
  ungroup() |> 
  ggplot(aes(x = reorder(community_desc, numberOfRentalProps), y = numberOfRentalProps)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs( title = "Number of Rental Applications by Each Community", subtitle = "Data from 1991 to 2024", caption = "Source: Minneapolis Data Portal" ) +
  labs( x = "Community", y = "Number of Rental Applications" )

# Task 4

# Show the number of rental applications issued for each year. Use the year_issued column. 

rental_Data |> 
  filter(!is.na(year_issued)) |> 
  group_by(year_issued) |> 
  summarise(numberOfApps = n()) |> 
  arrange(desc(numberOfApps)) |> 
  ungroup()

# Task 5

# Using the above table as input to ggplot (similar to what was done in assignment
# A2.7, Part I), create a line chart that shows the total number of rental applications
# over the years. Except for the year 1999, there seems to be an overall trend in the data.  

rental_Data |> 
  filter(!is.na(year_issued)) |> 
  group_by(year_issued) |> 
  summarise(numberOfApps = n()) |> 
  arrange(desc(numberOfApps)) |> 
  ungroup() |> 
  ggplot(aes( x = ymd(year_issued, truncated = 2L), y = numberOfApps)) +
  geom_line(linetype = "solid", color = "gray", linewidth = 1) +
  geom_point(color = "black", size = 3) +
  labs( title = "Title")
  
# Task 6

# We will use the columns created in Task 1 here. Create the following tables that
# show the total number of applications issued for each year, month, day, and each weekday.
# Once you create one table, you should be able to reuse the code and make appropriate modifications
# in the column references. 

#year
rental_Data |> 
  group_by(year_issued) |> 
  summarise(numberOfRentalProps = n()) |> 
  arrange(desc(numberOfRentalProps)) |> 
  ungroup()

#month
rental_Data |> 
  group_by(month_issued) |> 
  summarise(numberOfRentalProps = n()) |> 
  arrange(desc(numberOfRentalProps)) |> 
  ungroup()

#day
rental_Data |> 
  group_by(day_issued) |> 
  summarise(numberOfRentalProps = n()) |> 
  arrange(desc(numberOfRentalProps)) |> 
  ungroup()

#weekday
rental_Data |> 
  group_by(week_day_issued) |> 
  summarise(numberOfRentalProps = n()) |> 
  arrange(desc(numberOfRentalProps)) |> 
  ungroup()

# Task 7

# In table I, as well as the line chart earlier, we could notice that year 1999
# had high number of applications. We would like to zero-in to this year. Filter
# the rental data to only include the year 1999. 

# rental_Data |> 
#   filter(year_issued == '1999') 

# notice how we are using quotes for the year value as year_issued column has character (chr) data type. 
# For this data, using group_by, summarize and arrange, find the month that had the highest number of applications. 

rental_Data |> 
  filter(year_issued == '1999') |> 
  group_by(month_issued) |> 
  summarise(numberOfRentalProps = n()) |> 
  arrange(desc(numberOfRentalProps)) |> 
  ungroup()

# Part 3

rental_Data |> 
  glimpse()


# Question 1

# bar graph for the highest number of days for a rental in each city

rental_Data |> 
  filter(!is.na(owner_city)) |> 
  group_by(owner_city) |> 
  summarise(maxNumberOfDays = max(numberOfDays)) |> 
  arrange(desc(maxNumberOfDays)) |> 
  head(20) |> 
  ungroup()

rental_Data |> 
  filter(!is.na(owner_city)) |> 
  group_by(owner_city) |> 
  summarise(maxNumberOfDays = max(numberOfDays)) |> 
  arrange(desc(maxNumberOfDays)) |> 
  head(10) |> 
  ungroup() |> 
  ggplot(aes(x =reorder(owner_city, maxNumberOfDays), y = maxNumberOfDays)) +
  geom_bar(stat = "identity", fill = "steelblue") + 
  labs( title = "Highest number of days for each city") + 
  labs( x = "City", y = "Number of Rental Applications" )

# Question 2

# horozontal bar chart for the mean number of days for a rental from each week day

rental_Data |> 
  filter(!is.na(week_day_issued)) |> 
  group_by(week_day_issued) |> 
  summarise(meanNumberOfDays = mean(numberOfDays)) |> 
  arrange(desc(meanNumberOfDays)) |> 
  head(10) |> 
  ungroup() |> 
  ggplot(aes(x = week_day_issued, y = meanNumberOfDays)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  coord_flip() +
  labs( title = "Mean number of days for day of the week") + 
  labs( x = "Day of the week", y = "Number of Rental Applications" )

# questoin 3

# scatter plot for each day showing its max number of rental days and it min number of rental days

rental_Data |> 
  group_by(day_issued) |> 
  summarise(
    maxNumberofDays = max(numberOfDays, na.rm = TRUE),
    minNumberOfDays = min(numberOfDays, na.rm = TRUE)
  ) |> 
  ungroup() |> 
  ggplot(aes(x = maxNumberofDays, y = minNumberOfDays, color = day_issued)) +
  geom_point() +
  theme_minimal() +
  labs( title = "PLot for highest and loest number of days for each day") + 
  labs( x = "Max Number of Days", y = "Min Number of Days" )

# question 4

#

rental_Data |> 
  group_by(week_day_issued) |> 
  summarise(
    meanNumberofDays = mean(numberOfDays, na.rm = TRUE),
    NumberOfApplications = n()
  ) |> 
  arrange(desc(meanNumberofDays)) |> 
  ungroup()  

rental_Data |> 
  filter(!is.na(year_issued)) |> 
  group_by(year_issued) |> 
  summarise(minNumberOfDays = min(numberOfDays)) |> 
  ungroup() |> 
  ggplot(aes( x = ymd(year_issued, truncated = 2L), y = minNumberOfDays)) +
  geom_line(linetype = "solid", color = "gray", linewidth = 1) +
  geom_point(color = "black", size = 3) +
  labs( title = "Min number of days each year", x = "Year", y = "Number of days")

rental_Data |> 
  View()











