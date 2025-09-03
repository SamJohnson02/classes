# Load the libraries
library(tidyverse)
library(janitor)
library(readr)

# Import data
LAX_Data <- read_csv("Data Science/Los_Angeles_International_Airport_-_Passenger_Count_By_Carrier_Type.csv")

LAX_Data |> 
  glimpse()


# Convert the dataframe into a tibble format if needed
LAX_Data <- as_tibble(LAX_Data)

LAX_Data <- LAX_Data |> 
  as_tibble()


LAX_Data2 <- LAX_Data |> 
  select(Arrival_Departure, FlightType)

LAX_Data |> 
  select(Arrival_Departure, FlightType)

LAX_Data <- LAX_Data |> 
  select(-DataExtractDate)

LAX_Data <- LAX_Data |> 
  rename(ReportedDate = ReportPeriod)

LAX_Data <- LAX_Data |> 
  mutate(ReportedDate2 = substr(ReportedDate,1,10))

LAX_Data <- LAX_Data |> 
  mutate(newDate1 = as.Date(ReportedDate, format = "%m/%d/%Y"))

LAX_Data <- LAX_Data |> 
  mutate(newDate2 = mdy_hms(ReportedDate))

LAX_Data <- LAX_Data |> 
  mutate(newDate3 = mdy(ReportedDate2))





