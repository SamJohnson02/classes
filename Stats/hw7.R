#1 create a vector x in R: x=c(10, 8, 12, 15, 13, 11, 6, 5)

#1a: What is the point estimate of the population mean?
x <- c(10, 8, 12, 15, 13, 11, 6, 5)
sample_mean <- mean(x)
sample_mean # = 10

#1b: What is the point estimate of the population standard deviation?
sample_sd <- sd(x)
sample_sd # = 3.46

#1c: For a 95% confidence interval, what is the t value with 7 degrees of freedom
t_value <- qt(0.975, df = 7)
t_value

#1d: With 95% confidence, what is the margin of error for the estimation of the population mean? 
margin_of_error <- t_value * (sample_sd / sqrt(length(x)))
margin_of_error

#1e: What is the 95% confidence interval for the population mean?
lower_bound <- sample_mean - margin_of_error
upper_bound <- sample_mean + margin_of_error
lower_bound
upper_bound

#2: As the number of degrees of freedom for a t distribution increases, 
  # the difference between the t distribution and the standard normal distribution
  # Answer: becomes smaller

#3: From a population that is normally distributed, a sample of 25 elements is
  # selected and the standard deviation of the sample is computed. 
  # For the interval estimation of μ, the proper distribution to use is the
  # Answer: t distribution with 24 degrees of freedom.

#4: The t value for a 95% confidence interval estimation with 96 degrees of freedom is
qt(0.975, df=96)
#or
qt(0.025, 96, lower.tail = F)

#5: As the sample size increases, the margin of error
  # Answer: the margin of error decreases

#6: The manager of a grocery store has taken a random sample of 144 customers.
  # The average length of time it took these 144 customers to check out was
  # 3 minutes and the sample standard deviation was 1 minute.

#6a: The standard error of the mean equals ____
# .083

t_value <- qt(0.95, df = 143)  # 0.95 because it's a 90% confidence interval, two-tailed
t_value


#6c: 
# Given values
sample_sd <- 1                # Sample standard deviation
sample_size <- 144            # Sample size
confidence_level <- 0.90

# Calculate standard error of the mean
sem <- sample_sd / sqrt(sample_size)

# Calculate the t-value for a 90% confidence interval with 143 degrees of freedom
t_value <- qt(0.95, df = sample_size - 1)

# Calculate margin of error
margin_of_error <- t_value * sem
margin_of_error

#6d: 
# Given sample mean
sample_mean <- 3

# Calculate confidence interval
lower_bound <- sample_mean - margin_of_error
upper_bound <- sample_mean + margin_of_error

# Display the confidence interval
c(lower_bound, upper_bound)












