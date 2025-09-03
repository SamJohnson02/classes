stockton <- read_csv("Code/Stats/stockton.csv")

plot(stockton$price ~ stockton$sqft)

ex2 = lm(stockton$price ~ stockton$sqft)
# lm(price~sqft, data = stockton)

summary(ex2)

b0 = -30637.548
b1 = 94.667


b0 + b1*2000

#----------------------

x=c(1, 2, 3, 4, 5, 6, 7, 8)
y=c(0, 5.5, 33, 45, 32, 15, 3, -10)

mean(x)
mean(y)

ex3 = lm(y~x)
summary(ex3)

aov(ex3) #ssr and sse
