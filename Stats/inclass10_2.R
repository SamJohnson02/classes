560 / 800
612 / 900

1.96 * sqrt(( (.7 * .3) / 800 ) + ( (.68*.32) / 900))

n1 = 800
n2 = 900

x1 = 560
x2 = 612

pbar1 = x1/n1
pbar2 = x2/n2

alpha = 0.05

Z_val = qnorm(alpha / 2, 0, 1, lower.tail = F)
me = Z_val * sqrt(( (pbar1 * (1 - pbar1)) / n1 ) + ( (pbar2*(1 - pbar2 )) / n2))

prop.test(c(x1, x2), c(n1,n2), 
          alternative = c("two.sided"),
          conf.level = .95,
          correct = F)

?prop.test

sqrt(0.79119)

pbar = (x1+x2)/(n1+n2)

z_test = (pbar1 - pbar2) / sqrt(pbar * (1 - pbar) * (1/n1 + 1/n2))

pnorm(.90, lower.tail = F) * 2
