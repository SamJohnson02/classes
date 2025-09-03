library(tidyverse)
library(janitor)
library(ggthemes)
library(esquisse)
library(palmerpenguins)

esquisse::esquisser(penguins)


penguins %>%
 filter(!is.na(bill_length_mm)) %>%
 filter(!is.na(bill_depth_mm)) %>%
 ggplot() +
 aes(x = bill_length_mm, y = bill_depth_mm, colour = species, size = body_mass_g) +
 geom_point() +
 scale_color_hue(direction = 1) +
 labs(x = "Bill Length (mm)", y = "Bill Depth (mm)", 
 title = "Scatter Plot", subtitle = "Palmer Penguins", caption = "Source: Palmer Penguins Dataset") +
 ggthemes::theme_wsj() +
 theme(legend.position = "bottom", legend.justification = "left", legend.text = element_text(size = 12L))


