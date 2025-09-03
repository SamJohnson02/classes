price = c(54,57,54,58,55,60,71,63,62,66)

summary(price)

sd(price)
var(price)
IQR(price)

y <- c(5,7,9,12,10,13,16,16)
x <- c(2,4,8,5,7,8,16,6)

cov(x, y)
cor(x,y)

library(ggplot2)
data("economics")

sd(economics$uempmed)

cor(economics$psavert, economics$uempmed)
