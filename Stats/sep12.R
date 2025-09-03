age<-c(19,20,25)

y="age of student"

name<-c("Alex", "Sarah", "Kate")

roster=data.frame(
  name=c("Dave", "Sam", "Suzi", "Ram"), 
  age=c(19,20,24,18), 
  test=c(90,92,78,84))

str(roster) #structure of the df
nrow(roster) #number of rows
ncol(roster) #number of columns

rm(roster) #remove from work space
rm(age)

name=c("Dave", "Sam", "Suzi", "Ram")
sex=c("male", "male", "female", "male")
age=c(19,20,24,18)
test=c(90,92,78,84)

roster<- data.frame(name, age, test, sex)

roster$sex<-as.factor(roster$sex) #convert sex variable from df into a factor

sex<-as.factor(sex) #convert sex variable into factor

mean(roster$age) #get average from variable in the df

mean(roster$age)>22 #logical operation, returns false

x=5
x==9
x!=6

x!=6 & x==5 #true

x==6 | x==5 #true

(x==4 & x==4) | (x==5 & x!=10)

name=c("Tom", "Sarah", "Jas")
gpa=c(2.5, 2.95, 3.2)
gpa[name=="Jas"]
name[gpa>2.8]
gpa[name=="Sarah"]>3.0

help(log)

log(1024, base=4)

x = c(1, 2, 3)
y = c(4, 5)
x+y

x=c(1,2,3)
y=c(4,5)


nrow(cars)
ncol(cars)
str(cars)

library(ggplot2)
data(mpg)
?mpg

table(mpg$manufacturer)
table(mpg$class)

install.packages("dslabs")
library(dslabs)
data(movielens)
?movielens

nrow(movielens)

