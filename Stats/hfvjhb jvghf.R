x=c(10, 8, 12, 15, 13, 11, 6, 5)

pop_mean <- mean(x) # point estimate = 10

pop_sd <- sd(x) # point estimate = 3.46

t <- qt(.025 ,7, lower.tail = F)

n = length(x)

df = n -1

moe = t * (pop_sd / sqrt(n))

high = pop_mean + moe
low = pop_mean - moe

high
low


qt(.025, 95, lower.tail = F)

1 / sqrt(144)

qt(.05, 143, lower.tail = F)

qt(.05, 143, lower.tail = F) * (1 / 12)




qt(.025, 299, lower.tail = F) * sqrt((.4 * .6) / 300) 

qnorm(.011)




