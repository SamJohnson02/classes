library(tidyverse)
library(ggplot2)
library(ggthemes)
library(janitor)
library(readr)

complaints <- read_csv("Data Science/complaintsSmall.csv")
View(complaints)



# check the current column names
complaints |> 
  glimpse()

# clean up the column names and reassign to the same data frame
complaints <- complaints |> 
  clean_names()

# check the new column names
complaints |> 
  glimpse()

# Using mutate and appropriate function, extract year from date field 
complaints <- complaints |>
  mutate(year_received = format(date_received, format = "%Y"))

# Using mutate and appropriate function, extract the month from the date field
complaints <- complaints |>
  mutate(month_received = format(date_received, format = "%m"))

# Using mutate and appropriate function, extract the day from the date field
complaints <- complaints |>
  mutate(day_received = format(date_received, format = "%d"))

# Let check the number of complaints filed for each year. Note: CFPB was
# established in July 2010 and so the data begins to show
# from 2011 onwards. 

complaints |>
  group_by(year_received) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup()

# check the number of records for each month to find any patterns
complaints |>
  group_by(month_received) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup()

# Based on the result above, let's categorize the months and create a new 
# variable (column) called month_group
complaints <- complaints |>
  mutate(month_group = 
           if_else(month_received %in% c('08', '07', '09', '10'), "fall",
                   if_else(month_received %in% c('01', '02', '11', '12'), "winter"    , "spring"   )))

# Now that month_group column has been created, let aggregate the results
# for each month group and also create a bar chart. 
complaints |>
  group_by(month_group) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |>
  ggplot(aes(x = reorder(month_group, numberOfRecords), y = numberOfRecords)) +
  geom_bar(stat = "identity", fill = "steelblue")

# Let's look at the number of records for the variable (column) disputed
complaints |>
  group_by(consumer_disputed) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() 

# Let's also try to find out the percentage along with the number of records.
# By using mutate function we can create a new column for the tabular data shown above. 
complaints |>
  group_by(consumer_disputed) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |> 
  mutate(percent = numberOfRecords / sum(numberOfRecords) * 100)

# We would like to investigate if there are differences in the company response
# when consumer has disputed or not.  We will create two tables that shows the
# number of records for company responses when the consumer has disputed and 
# when the consumer has not disputed. We will first create a sub-group when 
# consumer has not disputed. 

disputedNo <- complaints |>
  filter(consumer_disputed == "No") |>
  group_by(company_response_to_consumer) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |>
  mutate(percent = numberOfRecords / sum(numberOfRecords) * 100, disputed = "No")

# Now we will modify the above code to create the subgroup where the consumer has disputed. 
disputedYes <- complaints |>
  filter(consumer_disputed == "Yes") |>
  group_by(company_response_to_consumer) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |>
  mutate(percent = numberOfRecords / sum(numberOfRecords) * 100, disputed = "Yes")

# Now we will combine the two tabular data into a single tabular data. Since
# both the tables have the same number of columns and same data type for each column it will work. 
disputedYesNo <- rbind(disputedNo, disputedYes)

# Let's view the resulting table
# View in the console
disputedYesNo 

# View it using the viewer
disputedYesNo |> 
  View()

# Let's create a bar chart that shows the percentage of records (cases) for 
# company response to consumer for both disputed and not disputed cases
disputedYesNo |>
  ggplot(aes(x = company_response_to_consumer, y = percent, fill = disputed)) +
  geom_col(position = position_dodge())

# Suppose now we wanted a different view where we would like to see all 
# the company responses for disputed and not disputed
disputedYesNo |> 
  ggplot(aes(x = disputed, y = percent, fill = company_response_to_consumer)) +
  geom_col(position = position_dodge()) 

# Let's create a line chart that shows the number of records (consumer complaints filed) over the years
complaints |>
  group_by(year_received) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |> 
  ggplot(aes(x = year_received, y = numberOfRecords)) +
  geom_line(linetype = "dashed", color = "#0099f9", linewidth = 2) + 
  geom_point(color = "#0099f9", size = 5)

# While the points(dots) are shown, the line is missing. We will need to treat
# year_received column as a time dimension. We will use the lubridate package 
# that is part of tidyverse. Using the ymd function of lubridate we can treat year_received as a temporal dimension.
complaints |>
  group_by(year_received) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |> 
  ggplot(aes(x = lubridate::ymd(year_received, truncated = 2L), y = numberOfRecords)) +
  geom_line(linetype = "solid", color = "#0099f9", linewidth = 2) + 
  geom_point(color = "#0099f9", size = 5)

# Test this out in your console:
# Suppose we have a set of date values. Notice these are in character format. 
some_dates <- c("09-01-23", "09-01-24", "09-01-25")

# when we apply the ymd function to it, we can convert it to date. 
ymd(some_dates)

# In the same way, we could convert a character value "2023" into date. We need
# to apply truncated argument since we only have year and not date and month.  
ymd("2023", truncated = 2L)

# Now let's add the axis-labels and chart titles
complaints |>
  group_by(year_received) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |> 
  ggplot(aes(x = lubridate::ymd(year_received, truncated = 2L), y = numberOfRecords)) +
  geom_line(linetype = "dashed", color = "#0099f9", linewidth = 2) + 
  geom_point(color = "#0099f9", size = 5) +
  labs(
    title = "Growth in consumer complaints to CFPB",
    subtitle = "Data from 2011 to 2023",
    caption = "Source: CFPB dataset"
  ) + 
  labs(
    x = "Year",
    y = "Number of Complaints"
  )

# We can embellish the chart further by customizing the title, subtitle, and caption
complaints |>
  group_by(year_received) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |> 
  ggplot(aes(x = lubridate::ymd(year_received, truncated = 2L), y = numberOfRecords)) +
  geom_line(linetype = "dashed", color = "#0099f9", linewidth = 2) + 
  geom_point(color = "#0099f9", size = 5) +
  labs(
    title = "Growth in consumer complaints to CFPB",
    subtitle = "Data from 2011 to 2023",
    caption = "Source: CFPB dataset"
  ) + 
  labs(
    x = "Year",
    y = "Number of Complaints"
  ) +
  theme(
    plot.title = element_text(color = "#0099f9", size = 20, face = "bold", hjust = 0.5),
    plot.subtitle = element_text(size = 13, face = "bold", hjust = 0.5),
    plot.caption = element_text(face = "italic", hjust = 0)
  )

#PART 2

# Refer to the example below that shows how we can filter the aggregated results
# and then crate a (horizontal) bar chart. 

# Let's first run the code below that shows the total number of records for each
# type of company response. 
complaints |>
  group_by(company_response_to_consumer) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() 

#The result is tabular data that has two columns and multiple rows. Suppose we
# would like to filter this result further to only have rows with #numberOfRecords
# greater than 100000
complaints |>
  group_by(company_response_to_consumer) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |> 
  filter(numberOfRecords > 100000)

# Notice how we added the filter at the end. We could create a bar chart now that
# shows this table as a chart. Notice the use of coord_flip() at the end # which creates a horizontal bar chart. 
complaints |>
  group_by(company_response_to_consumer) |>
  summarise(numberOfRecords = n()) |>
  arrange(desc(numberOfRecords)) |>
  ungroup() |> 
  filter(numberOfRecords > 100000) |> 
  ggplot(aes(x = reorder(company_response_to_consumer, numberOfRecords), y = numberOfRecords)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(
    title = "Number of Complaits by Each Company Response",
    subtitle = "Data from 2011 to 2023",
    caption = "Source: CFPB dataset"
  ) + 
  labs(
    x = "Company Response",
    y = "Number of Complaints"
  ) + 
  coord_flip()

#TASK 1:

# Summarize the complaints data (similar to what was done in Part I) to show the
# total number of records (complaints) for each product (there is a column product
# in the complaints dataframe). Filter the aggregated data to only show the number
# of records less than 50000

complaints |> 
  group_by(product) |> 
  summarise(numberOfRecords = n()) |> 
  arrange(desc(numberOfRecords)) |> 
  ungroup() |> 
  filter(numberOfRecords < 50000)
  
#TASK2:

# Using the code that generated the above table as input to ggplot and create a
# horizontal bar chart that shows the same information

complaints |> 
  group_by(product) |> 
  summarise(numberOfRecords = n()) |> 
  arrange(desc(numberOfRecords)) |> 
  ungroup() |> 
  filter(numberOfRecords < 50000) |> 
ggplot(aes(x = reorder(product, numberOfRecords), y = numberOfRecords)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(
    title = "Number of Complaits for each product, under 50000",
    subtitle = "Data from 2011 to 2023",
    caption = "Source: CFPB dataset"
  ) + 
  labs(
    x = "Company Response",
    y = "Number of Complaints"
  ) + 
  coord_flip()

#TASK 3:
# Revise the code that you created in Task 1 to filter for number of records
# greater than 100000.

complaints |> 
  group_by(product) |> 
  summarise(numberOfRecords = n()) |> 
  arrange(desc(numberOfRecords)) |> 
  ungroup() |> 
  filter(numberOfRecords > 100000)


#TASK 4:
# Now create a horizontal bar chart using the above R code as input to ggplot

complaints |> 
  group_by(product) |> 
  summarise(numberOfRecords = n()) |> 
  arrange(desc(numberOfRecords)) |> 
  ungroup() |> 
  filter(numberOfRecords > 100000) |> 
  ggplot(aes(x = reorder(product, numberOfRecords), y = numberOfRecords)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(
    title = "Number of Complaits for each product, under 50000",
    subtitle = "Data from 2011 to 2023",
    caption = "Source: CFPB dataset"
  ) + 
  labs(
    x = "Company Response",
    y = "Number of Complaints"
  ) + 
  coord_flip()

#TASK 5:
# Now we will focus on companies. Modify the code used in Task 1 so that we can
# get the number of records (complaints) for each company (there is a column called company).
# Filter the number of records to be greater than 50000 
# (i.e. companies for which CFPB has received more than 50000 complaints from consumers)

complaints |> 
  group_by(company) |> 
  summarise(numberOfRecords = n()) |> 
  arrange(desc(numberOfRecords)) |> 
  ungroup() |> 
  filter(numberOfRecords > 50000)

#TASK 6:
# Using the tabular data as input to ggplot, create a horizontal bar chart that shows this information. 

complaints |> 
  group_by(company) |> 
  summarise(numberOfRecords = n()) |> 
  arrange(desc(numberOfRecords)) |> 
  ungroup() |> 
  filter(numberOfRecords > 50000) |> 
  ggplot(aes(x = reorder(company, numberOfRecords), y = numberOfRecords)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(
    title = "Number of Complaits for each product, under 50000",
    subtitle = "Data from 2011 to 2023",
    caption = "Source: CFPB dataset"
  ) + 
  labs(
    x = "Company Response",
    y = "Number of Complaints"
  ) + 
  coord_flip()











