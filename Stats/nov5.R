# qnorm(.025, lower.tail = F)

p_bar=0.44
n=500
alpha=0.05
z_value=qnorm(p=alpha/2, lower.tail=F)
se=sqrt(p_bar*(1-p_bar)/n)
me = z_value * se
lower_bound=p_bar - me
upper_bound=p_bar + me
ci = c(lower_bound, upper_bound)
ci

pt(1.55, 19, lower.tail = T) # T is default, to the left

pt(2.12, 19, lower.tail = F) # to the right

pt(-1.4, 19, lower.tail = T)

pt(1.5, 19) - pt(-1.5, 19)


qt(.025, 12, lower.tail = F)

qt(.05, 50, lower.tail = T)


qt(.05, 25)

qt(.05, 49, lower.tail = F)


me = 1.677 * (4 / sqrt(50))
me


sample_mean = mean(miami$Rating)

t.test(miami$Rating)


xc = sqrt((.222*(1-.222))/ 900)

.22 + 1.96*.014

.22 - 1.96*.014


qnorm(.05)


pt(2.3, df = 63, lower.tail = F)

qt(0.05, df = 63, lower.tail = F)

pt(-1.1, 24)





