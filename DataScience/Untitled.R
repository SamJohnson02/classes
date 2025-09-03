num_houses_sold <- c(0,1,2,3,4)
num_days <- c(20,30,24,16,10)

ha <- data.frame(num_houses_sold, num_days)

ha
  
ha <- ha |> 
  mutate(rel_freq = (num_days / 100)) |> 
  mutate(rowX = (num_houses_sold * num_days) / 100) |> 
  mutate(x_u = (num_houses_sold - 1.66)) |> 
  mutate(x_u2 = (x_u ^2)) |> 
  mutate(x_u2 * rel_freq)

sum(ha$`x_u2 * rel_freq`)


x = c(10,20,30,40)
fx = c(.2, .4, .3, .1)

q14

sum(q14$varVal)

evT = sum(q14$ev)

q14 <- data.frame(x , fx) |> 
  mutate(ev = (x = (fx * x))) |> 
  mutate(x_u = (x-evT)) |> 
  mutate(x_u2 = (x_u^2)) |> 
  mutate(varVal = (x_u2 * fx))
  






