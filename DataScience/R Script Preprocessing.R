library(readr)
library(tidyverse)
library(janitor)

input_file_path <- "_______replace_this_with_your_own_file_path------"
output_file_path <- "_______replace_this_with_your_own_file_path------"
tonnage_Data <- read_csv(input_file_path)

tonnage_Data |>  
  glimpse()

tonnage_Data <- tonnage_Data |> 
  clean_names()

tonnage_Data <- tonnage_Data |> 
  select(month, borough, communitydistrict, refusetonscollected, papertonscollected, mgptonscollected)


tonnage_Data <- tonnage_Data |> 
  mutate(year_collected = str_sub(month, 1,4),
         month_collected = str_sub(month, 8,9))

tonnage_Data <- tonnage_Data |> 
  mutate(date_constructed = paste0(year_collected, "/", month_collected, "/", "1"))

tonnage_Data <- tonnage_Data |> 
  mutate(date_constructed = as.Date(date_constructed))


tonnage_Data <- tonnage_Data |> 
  mutate(recycling_ratio = refusetonscollected / (papertonscollected + mgptonscollected))

tonnage_Data |> 
  select(recycling_ratio) |> 
  summary()


write.csv(tonnage_Data, output_file_path, row.names = FALSE)


