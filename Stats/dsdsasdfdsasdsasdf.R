x = salary$x
y = salary$y
mean_x = mean(x)
mean_y = mean(y)

sum((x - mean_x) * (y - mean_y))

sum((x - mean_x)^2)

model = lm(y ~ x)
summary(model)
b0 = 40.8279
b1 = 4.6967

1.101 * 10^-4


x = c(36, 20, 29, 33, 41, 27, 30, 45, 34, 22)
y = c(256, 142, 212, 255, 331, 173, 209, 297, 237, 182)

reg = lm(y ~ x)
summary(reg)
plot(y~x)
b0 = 9.02
b1 = 6.95

9.02 + b1 * 10

sqrt((100 / 20) + (120/30))


n1 = 20
n2 = 30
s1 = 100
s2 = 120
xbar1 = 52
xbar2 = 48

mean


a1 = hotel_1$Atlanta
a2 = hotel_1$Houston

n1 = 35
n2 = 40
xbar1 = mean(a1, na.rm = T)
xbar2 = mean(a2)
s1 = sd(a1, na.rm = T)
s2 = sd(a2)

pt(2, df = 43, lower.tail = F) * 2
pt(.75, df = 43, lower.tail = F) * 2
pt(1.33, df = 43, lower.tail = F) * 2
pt(3, df = 43, lower.tail = F) * 2


1- pnorm(2.273)

  