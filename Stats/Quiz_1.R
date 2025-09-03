data("faithful")

View(faithful)

table(cut(faithful$waiting, seq(40, 100, 10))) / 272


plot(faithful$eruptions, faithful$waiting)

hist(faithful$waiting)

x = c(24,27,24,28,25,30,31)

mean(x)
median(x)
summary(x)

quantile(x, .80)


data(mtcars)
View(mtcars)

table(am = mtcars$am, vs = mtcars$vs)








