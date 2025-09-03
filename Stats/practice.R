x = c(1,3,5,7,9)

y = 1:20

all(x + y == rep(x, 5) + y)

rep(x, 10) + y

identical(x + y, rep(x, 10) + y)

identical(5, 5)

all(5 == 5)

any(c(3,1) == c(1,5))
