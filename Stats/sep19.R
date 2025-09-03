library(ggplot2)
data(mpg)

table(mpg$class)

class_dist=data.frame(table(mpg$class)) #1A

barplot(table(mpg$class)) #1B

class_dist$Rel_Freq<-class_dist$Freq/sum(class_dist$Freq)

pie(class_dist$Rel_Freq)

pie(prop.table(table(mpg$class)))

pie(class_dist$Freq)

pie(table(mpg$class)) #1C

table(cut(mpg$cty, seq(9, 35, 5)))

summary(restaurant$Meal_Price)

addmargins(table(restaurant$Quality_Rating,
      cut(restaurant$Meal_Price, seq(9, 50, 10))))


round(prop.table(table(restaurant$Quality_Rating,
      cut(restaurant$Meal_Price, seq(9, 50, 10))), 1) * 100 ,2)
#step 1: create cross table, name it crosstab

crosstab<-table(restaurant$Quality_Rating,
                cut(restaurant$Meal_Price, seq(9, 50, 10)))

# step 2a: convert crosstab into row percentage
prop.table(crosstab, 1) *100 #1 is row % row adds to 100

# step 2b: convert crosstab into row percentage
prop.table(crosstab, 2) *100 #2 is col %, column adds to 100




#extra
plot(mpg$cty, mpg$hwy)
plot(mpg$cty ~ mpg$hwy)




