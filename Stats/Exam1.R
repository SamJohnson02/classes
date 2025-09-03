-3.4 * 1.2

y = c(10,8,4,3,7)
x = c(2,4,8,6,4)

plot(x,y)

cov(x,y)

sd(x)
sd(y)

cor(x,y)

ss = c(84,87,84,88,85,91.5,93,110)

boxplot(ss)
summary(ss)

range(ss)
quantile(ss, .50)
IQR(ss)
sd(ss)

sd(ss)

sqrt(324)
18/60

ww = c(3,5,7,3,2)
IQR(ww)

data("airquality")

hist(airquality$Ozone)

summary(airquality$Ozone)

IQR(airquality$Ozone)
table(airquality$Ozone)

quantile(airquality$Ozone, .25)

xx <- (airquality$Ozone[!is.na(airquality$Ozone)])

range(xx)

IQR(xx)
median(xx)
table(xx)

median(airquality$Ozone)

cor(airquality$Wind, airquality$Temp)
plot(airquality$Wind, airquality$Temp)

boxplot((airquality$Wind))
summary(airquality$Wind)

help("boxplot.stats")

library(ggplot2)
data("diamonds")

table(diamonds$cut)


sd(diamonds$price)
table(diamonds$cut, diamonds$color)

cor(diamonds$price, diamonds$depth)

plot(diamonds$price, diamonds$depth)

IQR(diamonds$color)

range(diamonds$color)

quantile(diamonds$color, .50)

sd(diamonds$color)










