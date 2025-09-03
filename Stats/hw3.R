library(ggplot2)
data(mpg) 

table= table(mpg$manufacturer, mpg$class)

addmargins(table)

addmargins(prop.table(table(mpg$manufacturer, mpg$class),2 )) *100 #Q2

addmargins(prop.table(table(mpg$manufacturer, mpg$class),1 )) *100 #Q2


plot(brand$brand_revenue, brand$value_change)

table(brand$industry, brand$value)

addmargins(table(brand$industry, cut(brand$value, breaks = seq(0, 60, by = 10))))


data("USArrests")      

hist( USArrests$Assault, breaks=seq(40, 340,20))

hist(USArrests$Assault, breaks=12)
hist(USArrests$Assault, breaks=8)


