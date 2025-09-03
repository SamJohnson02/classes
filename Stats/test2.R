choose(6, 2)
 3^4

pnorm(-1.96) 
pnorm(1.4) - pnorm(-1.96)

pnorm(1, lower.tail = F)

pnorm(230, 200, 25, lower.tail = F)

qnorm(.025, lower.tail = F)

sqrt((.7 * .3) / 144)

.038 * 1.96



x=c(100, 98, 110, 104, 106, 92, 108, 100, 96, 110)
p_m = mean(x)

p_e = sd(x)

qt(.025, 9, lower.tail = F)

ss = 2.262 * (6.168 / sqrt(10))

102.4 + ss
102.4 - ss


2 * pt(-2.032, 34)





qw = c(26200, 27000, 25000, 25500, 28200, 25000, 26500, 27500, 26800, 27000)

mean(qw)
sd(qw)

t.test(qw, 
       alternative = "greater",
       mu = 26470)

(.75 - .7) / sqrt( (.7 * (1 - .7)) / 200)



(1 - pnorm(1.543033, lower.tail = T))

x <- 150

n <- 200

p0 <- 0.70

test_statistic <- (x/n - p0) / sqrt(p0 * (1 - p0) / n)
test_statistic

library(dplyr)

# Data
x = c(26200, 27000, 25000, 25500, 28200, 25000, 26500, 27500, 26800, 27000)

# Population mean
mu = 26000

# Sample mean
x_bar = mean(x)

# Sample standard deviation
s = sd(x)

# Sample size
n = length(x)

# Test statistic, t
t = (x_bar - mu) / (s / sqrt(n))
t

1 - pnorm(t)


(1 - pt(1.54, 199) )/ 2
pt(1.41, 9, lower.tail = F)
