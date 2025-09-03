round(var(privatecolleges$admit_rate),2)

round(sd(privatecolleges$admit_rate),2)

privatecolleges$x_xbarsq=(privatecolleges$admit_rate - 
                            mean(privatecolleges$admit_rate))^2

sum(privatecolleges$x_xbarsq) / 29

cov(privatecolleges$admit_rate, privatecolleges$grad_rate)

cor(privatecolleges$admit_rate, privatecolleges$grad_rate)


x <- c(20,25,45)

sd(x)

-10 / 13

z = (x-mean(x)/sd(x))
z


x<- c(2,5,1,3,4,1,5,3,4,2)
y<- c(50,57,41,54,54,38,63,48,59,46)

data = data.frame(x,y)

data$xybar = 
  (data$x - mean(data$x)) * (data$y - mean(data$y)) #covariance 

sum(data$xybar) / 9 #covariance 

cov(data$x, data$y) #covariance

cov(data$x, data$y)  / (sd(x)*sd(y)) # correlation


