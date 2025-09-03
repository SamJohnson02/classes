
x = c(72, 65, 68, 64, 59, 65, 74, 59, 63, 65, 65, 61, 62, 68, 71)

n = length(x)

mean = mean(x)

u = 64

s = sd(x)

(mean - u/ (s / sqrt(n)))


t.test(x, mu = 64)

t.test(x,
       alternative="greater",
       mu=64,
       conf.level=.95)

pt(1.333333, 99, lower.tail = F)

  
z_score <- qnorm(1 - .0721)

# Print z-score
z_score


pnorm(1.28, lower.tail = F)

qnorm(.025, lower.tail = F)

mean(miami$Rating)

length(miami$Rating)

sd(miami$Rating)

t.test(miami$Rating,
       alternative = "two.sided",
       mu = 6.34,
       conf.level = .95)

qt(0.05, 49, lower.tail = F)

xxx = 1.67 * (4 / sqrt(50))

20 - xxx

20 + xxx



qt(0.025, 49, lower.tail = F)

asd = 2.0096 * (2.1628 / sqrt(50))

sdf = 6.34

sdf + asd

sdf - asd

