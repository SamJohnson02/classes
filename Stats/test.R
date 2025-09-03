library(readr)
usedcar <- read_csv("Code/Stats/usedcar.csv")
View(usedcar)

x = lm(price ~ mileage, data = usedcar)

summary(x)

b0 = 16.47
b1 = -0.06

16.47 + (-.06 * 20)

x = sqrt((128 / 65) + (72 / 36))
