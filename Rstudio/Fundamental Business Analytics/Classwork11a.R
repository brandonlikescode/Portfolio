rm(list=ls())
library(tidyverse)


ggplot(data = mtcars)
#Question 1
#wt= weight, mpg= miles per gallon, am= Transmission 0 = auto / 1 = manual

#Question 2
mtcars$am <- as.factor(mtcars$am)

#Question 3 
ggplot(data = mtcars)+
  geom_point(mapping = aes(x = wt, y = mpg, color = am))

