library(tidyverse)
library(dplyr)
library(tibble)
library(tidyr)


# Create table2
table2 <- tibble(
  country = c("Afghanistan", "Afghanistan", "Afghanistan", "Afghanistan", "Brazil", "Brazil"),
  year = c(1999, 1999, 2000, 2000, 1999, 1999),
  type = c("cases", "population", "cases", "population", "cases", "population"),
  count = c(745, 19987071, 2666, 20595360, 37737, 172006362)
)


table3 <- tibble(
  country = c("Afghanistan", "Afghanistan", "Brazil", "Brazil", "China", "China"),
  year = c(1999, 2000, 1999, 2000, 1999, 2000),
  rate = c("745/19987071", "2666/20595360", "37737/172006362", "80488/174504898", "212258/1272915272", "213766/1280428583")
)

# table 2

table2_case <- table2 |> 
  group_by(country, year) |> 
  filter(type == "cases") |> 
  rename(cases = count) |> 
  select(-type)

table2_population <- table2 |> 
  group_by(country, year) |> 
  filter(type == "population") |> 
  rename(population = count) |> 
  select(-type)

new_table2 <- left_join(table2_case, table2_population, by = c("country", "year"))

new_table2 <- new_table2 |> 
  mutate(ratio = (cases / population) * 10000)

table2 <- new_table2

#table 3

table3 <- table3 %>%
  separate(rate, into = c("cases", "population"), sep = "/") %>%
  mutate(
    cases = as.numeric(cases),
    population = as.numeric(population)
  ) |> 
  mutate(ratio = (cases / population) * 10000)

table3




