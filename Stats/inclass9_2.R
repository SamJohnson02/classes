qt(0.01, 35)


pt(-1.15, 35)

mean <- mean(hoursspent$hours)

hoursspent |> 
  tally()

sd(hoursspent$hours)


.2 / (3.7 / (sqrt(40)))

        
2 * pt(.28, 39, lower.tail = F)



t.test(hoursspent$hours, 
       alternative = c("greater"),
       mu=5.5,
       conf.level = .99)




prop.test(67, 120, .50, 
          alternative = c("two.sided"),
          conf.level = .95,
          correct = F)






sqrt(1.6333)

qnorm(0.0721, lower.tail = F)


prop.test(75, 300, .20,
          alternative = c("greater"),
          conf.level = .95,
          correct = F)

sqrt(4.6875)

qnorm()

pt(-2.032, 34, lower.tail = T)

prop.test(40, 50, .75,
           alternative = c("less"),
           conf.level = .95,
           correct = F)

pnorm(0.82, lower.tail = F)



sqrt(.24 / 300) * 2

qt(.05, 143, lower.tail = F)

.5^5

10 * .025 * .5^3

dbinom(0, 5, .5)

dbinom(2, 5, .5)

dbinom(4, 5, .5) + dbinom(5, 5, .5)

1 - pbinom(3, 5, .5)

pbinom(2, 10, .2)

- 1 / (5.2 / sqrt(36))

qt(.01, 35)

pt(1.55, 19)

pt(2.12, 19, lower.tail = F)

pt(-1.4, 19)

pt(1.5, 19) - pt(-1.5, 19)

qt(.05, 25)

qt(.05, 25, lower.tail = F)




