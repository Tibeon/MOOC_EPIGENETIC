plot(1:10)
# ou avec ggplot2
library(ggplot2)
ggplot(mtcars, aes(x = mpg, y = wt)) + geom_point()
