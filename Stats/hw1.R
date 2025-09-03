x <- seq(1:5)

x <- seq(1:5, from=.1)

help(seq)

x <- seq(from = 1, to = 5, by = .1)

length(x)

mean(x)
x[20]>2.5

y=c(2, 7, 3) 
x=c(4, 5) 

x+y

y+x

data1=data.frame(name=c("A", "B", "C", "D", "E", "F", "G", "H", "I", "J"), 
                 age=c(22, 23, 18, 20, 21, 25, 17, 31, 22, 21), 
                 gender=c("male", "male", "female", "male", "female", "male", "female", "female", "female", "male"))



prop.table(data1$gender)
table(data1$name)
table(data1$gender)

summary(data1)

data()

data("EuStockMarkets")
head(EuStockMarkets)

summary(EuStockMarkets)














