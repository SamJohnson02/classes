x <- c(34, 37, 33, 36, 30, 38, 40)
y <- c(3, 4, 6, 5, 9, 2, 1)

xMean = mean(x)

yMean = mean(y)

reg1 = lm(y~x)

plot(x,y)
abline(reg1)

yhat = 29.8481 + -.7215 * x

SST=sum((y-mean(y))^2)
print(SST)
SSR=sum((yhat-mean(y))^2)
print(SSR)
SSE=sum((y-yhat)^2)
print(SSE)

R_squared=SSR/SST

MSE = SSE/(7-2)

sqrt(MSE)

sqrt(MSE) / sqrt(68)

-.72 / .19






