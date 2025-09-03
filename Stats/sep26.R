#Pth percentile = L(base)p = 1 + (P/100 (n-1))

score = c(43, 54, 56, 61, 62, 66, 68, 69, 69, 70, 71, 72, 77, 78,
          79, 85, 87, 88, 89, 93, 95, 96, 98, 99, 99)


quantile(score, c(.25, .50, .75))

# 25th percentile == Q1
# 50th percentile == Q2 == median
# 75th percentile == Q3

salary = c(115,  132, 75, 79, 86, 92, 58, 150, 112, 90)

median(salary)

mean(salary)

quantile(salary, c(.25, .50, .75))

data(cars)

mean(cars$dist)

quantile(cars$dist, .9)

median(cars$speed)

summary(salary)


# IQR == interquartile range, IQR = Q3 - Q1
# excludes first and last quarter
# range of the middle 50% of the data
# not sensitive to outliers

# Variance
# the difference between the value of each observation and the mean.

sqrt(56)






