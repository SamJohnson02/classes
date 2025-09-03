#install.packages("palmerpenguins")
library(palmerpenguins)
library(tidyverse)
data(package = 'palmerpenguins')

dim(penguins) # rows and columns
nrow(penguins) # number of rows
ncol(penguins) # number of columns

penguins |> dim()
penguins |> nrow()
penguins |> ncol()

penguins |> 
  glimpse()

summary(penguins)


penguins |> 
  filter(species == "Adelie", island == "Torgersen") |> 
  View()

table(penguins$species, penguins$island)

penguins |> 
  filter(species == "Chinstrap", island == 'Dream') |> 
  View()

#query for bill length < 50 and bill depth > 14
penguins |> 
  filter(bill_length_mm < 50,
         bill_depth_mm > 14) |> 
  View()

# and
penguins |> 
  filter(bill_length_mm < 50 &
           bill_depth_mm > 14) |> 
  View()

penguins |> 
  filter(bill_length_mm < 50) |> 
  filter(bill_depth_mm > 14) |>
  View()

# or
penguins |> 
  filter(bill_length_mm < 50 | 
           bill_depth_mm > 14) |> 
  View()

penguins |> 
  filter(bill_length_mm < 50) |> 
  filter(bill_depth_mm > 14,
         island == "Biscoe") |>
  View()

penguins |> 
  select(bill_length_mm , bill_depth_mm, island) |> 
  filter(bill_length_mm < 50) |> 
  filter(bill_depth_mm > 14,
         island == "Biscoe") |>
  View()

penguins |> 
  filter(bill_length_mm < 50) |> 
  filter(bill_depth_mm > 14,
         island == "Biscoe") |>
  select(bill_length_mm , bill_depth_mm, island) |> 
  View()

penguins |> 
  filter(species == "Adelie", island == "Torgersen") |> 
  select(species, island, year) |> 
  distinct() |> # no dupes
  View()


penguins |> 
  group_by(species) |> 
  tally() |> ungroup() # count if

penguins |> 
  group_by(species) |> 
  summarise(NumberOfRecords = n()) |>
  mutate(PercentageOfRecords = (NumberOfRecords * 100)/sum(NumberOfRecords)) |> 
  arrange(desc(PercentageOfRecords)) |> 
  ungroup() # renames n 

penguins |> 
  group_by(species) |> 
  summarise(NumberOfRecords = n(),
            MeanBillLength = mean(bill_length_mm, na.rm = TRUE), 
            MeanBillDepth = mean(bill_depth_mm, na.rm = TRUE)) |> 
  ungroup()

table1 <- penguins |> 
  group_by(species) |> 
  summarise(NumberOfRecords = n(),
            MeanBillLength = mean(bill_length_mm, na.rm = TRUE), 
            MeanBillDepth = mean(bill_depth_mm, na.rm = TRUE)) |> 
  ungroup()

penguins |> 
  group_by(year) |> 
  summarise(MeanBillDepth = mean(bill_depth_mm, na.rm = TRUE),
            Count = n()) |> 
  ungroup()
            
penguins |> 
  filter(is.na(bill_length_mm) | is.na(bill_depth_mm)) |> 
  tally() # 12

penguins |> 
  filter(!is.na(bill_length_mm) & !is.na(bill_depth_mm)) |> 
  tally()


penguins123 <- penguins |> 
  filter(!is.na(bill_length_mm) & !is.na(bill_depth_mm)) |> 
  mutate(billRatio = bill_length_mm / bill_depth_mm) |> 
  select (species, billRatio)
# not (a or B) == not a and not b

penguins |> 
  filter(!is.na(bill_length_mm) & !is.na(bill_depth_mm)) |> 
  mutate(billRatio = bill_length_mm / bill_depth_mm) |> 
  group_by(species) |> 
  summarize(
    meanBillRatio = mean(billRatio, na.rm = TRUE), 
    count = n()) |> 
  ungroup()

penguins |> 
  filter(!is.na(bill_length_mm) & !is.na(bill_depth_mm)) |> 
  mutate(billRatio = bill_length_mm / bill_depth_mm) |> 
  group_by(island) |> 
  summarize(
    meanBillRatio = mean(billRatio, na.rm = TRUE), 
    count = n()) |> 
  ungroup()

#17
penguins |> 
  filter(!is.na(bill_length_mm) & !is.na(bill_depth_mm)) |> 
  mutate(MassToFlipperRatio = body_mass_g / flipper_length_mm) |> 
  group_by(sex) |> 
  summarise(
    meanMassToFlipperRatio = mean(MassToFlipperRatio, na.rm = TRUE),
    count = n()) |>
  ungroup()

#18
penguins |> 
  filter(!is.na(bill_length_mm) & !is.na(bill_depth_mm)) |> 
  mutate(fLengthToBillLength = flipper_length_mm / bill_length_mm) |> 
  group_by(sex) |> 
  summarise(
    meanfLengthToBillLength= mean(fLengthToBillLength, na.rm = TRUE),
    count = n()) |>
  ungroup()
  





























