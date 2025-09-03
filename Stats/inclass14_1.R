x <- c(34, 37, 33, 36, 30, 38, 40)
y <- c(3, 4, 6, 5, 9, 2, 1)

xMean = mean(x)

yMean = mean(y)


ex1 = lm(y~x)

predict(ex1)

yhat = 30 - 0.72*x
yhat0 = predict(ex1)

aov(ex1) # SSR and 

sum((y - yhat0)^2) # SSE

summary(ex1) # (intercept - Estimate Std = b0) and (x - estimate Std = b1) and (Multiple R-squared:  0.8117 = R squared)

pt(-4.6, 5, lower.tail = t) * 2

# pval = 0.006 < alpha 0.05: we reject 
# the estimated coefficient b1 is statistically significant