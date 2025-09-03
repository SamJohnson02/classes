n1 = 24
n2 = 28
xbar1 = 29.8
xbar2 = 27.3
s1 = 2.56
s2 = 1.81
a = .10

df_function <- function(arg1, arg2, arg3, arg4) # n1 = arg 1, n2 = arg2 s1 = arg3, s2 = arg4
{ 
  (((arg3^2 / arg1) + (arg4^2 / arg2))^2) / 
    (((1/(arg1-1)) * (arg3^2 / arg1)^2) +  ((1/(arg2-1)) * (arg4^2 / arg2)^2)) 
}

df = df_function(n1, n2, s1, s2)

margin_of_error_function <- function(a, df, tail, s1, n1, s2, n2) {
  qt(a/2, df, lower.tail = tail) * sqrt((s1^2 / n1) + (s2^2 / n2))
}

margin_of_error_function(a, df, FALSE, s1, n1, s2, n2)

qt(.05, df, lower.tail = F)

1.683275 * sqrt((2.56^2/ 24) + (1.81^2) / 28)


#####


n1 = 28
n2 = 22

xbar1 = mean(checkacct$Cherry_Grove)
xbar2 = mean(checkacct$Beechmont, na.rm = T)

s1 = sd(checkacct$Cherry_Grove)
s2 = sd(checkacct$Beechmont, na.rm = T)

df = df_function(n1, n2, s1, s2)

a = .05

qt(.025, 47.8, lower.tail = F)

margin_of_error_function(a, df, FALSE, s1, n1, s2, n2)

t.test(checkacct$Cherry_Grove,
       checkacct$Beechmont)


pt(4.003, 40.59, lower.tail = F)
qt(.05, 40, lower.tail = F)


#####################################

A=c(32, 27, 26, 25, 29, 31, 25)
B=c(28, 22, 27, 24, 24, 25, 28, 27)

t.test(A,B, conf.level = .95,
       alternative = c("greater"),
       mu = 0)


###################################################

Buffalo = c(28, 27, 39, 23, 19, 16, 21, 31, 2, 32, 10, 14)
Boston = c(23, 14, 11, 19, 21, 4, 9, 12, 12, 6)

mean(Buffalo)

sd(Boston)

t.test(Buffalo, Boston, conf.level = .95,
       alternative = c("greater"))
##################




n1 = 250
n2 = 150
x1 = 120
x2 = 60
pbar1 = 0.48
pbar2 = 0.4

z = qnorm(.025, lower.tail = F)

z * sqrt((.48 * .52) / 250 + (.4 * .6) / 150)


prop.test(x = c(x1,x2), n= c(n1,n2),correct = F, conf.level = .95)


pbar = ((x1+x2) / (n1 + n2))

sqrt(pbar * (1 - pbar) * (1/n1 + 1/n2))


z_calc = (pbar1 - pbar2) /
  sqrt((.45*(1-.45)) * (1/250 + 1/150))


round(pnorm(1.56, lower.tail = F),2)
# = 0.6

#reject null if p-val is less than or equal to alpha, its not less than, cannot reject

# we cannot say the campaign worked

z_func <= function(arg1, arg2, arg3, arg4, arg5) {
  () /
    sqrt(((1 - ))*((1 - )))
}



prop.test(x = c(x1,x2), n= c(n1,n2),correct = F, conf.level = .95)

prop.test(x = c(x1,x2), n= c(n1,n2),correct = F, conf.level = .90, alternative = c("greater"))

sqrt(2.4242)


































