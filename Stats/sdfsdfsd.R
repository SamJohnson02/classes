xbar1 = 45
xbar2 = 42
s1 = 85
s2 = 90
n1 = 10
n2 = 12

df_function <- function(arg1, arg2, arg3, arg4) # n1 = arg 1, n2 = arg2 s1 = arg3, s2 = arg4
{ 
  (((arg3^2 / arg1) + (arg4^2 / arg2))^2) / 
    (((1/(arg1-1)) * (arg3^2 / arg1)^2) +  ((1/(arg2-1)) * (arg4^2 / arg2)^2)) 
}

df_function(n1, n2, sqrt(s1), sqrt(s2))

qt(0.025, 20, lower.tail = F)


.5 / (sqrt((1/80)+(.90/65)))

pt(3.08, df = 140)

330/ 1100

90500000 * .00001
