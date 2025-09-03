dbinom(0, 5, 0.5) 
dbinom(2, 5, 0.5) 
dbinom(4, 5, 0.5) + dbinom(5, 5, 0.5) 

pbinom(2, 10, .2)
1 - pbinom(3, 10, 0.2)

pnorm(150, 170, 15) # area to the left

1 - pnorm(150, 170, 15) # area to the right
pnorm(150, 170, 15, lower.tail = F) # area to the right


pnorm(190, 170, 15)  # area to the left

1 - pnorm(190, 170, 15) # area to the right

pnorm(40000, 36500, 5000, lower.tail = F)
1 - pnorm(40000, 36500, 5000)
