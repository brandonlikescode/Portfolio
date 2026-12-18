rm(list=ls())
library(tidyverse)


#Run ggplot(data = mpg). What do you see? Nothing as it is not a complete set
ggplot(data = mpg)  

#How many rows are in mpg? How many columns? 234 rows and 1 column

#What does the drv variable describe? Read the help for ?mpg to find out. DRV = drivetrain

#Make a scatterplot of hwy vs cyl.

ggplot(data = mpg, mapping = aes(x = hwy, y = cyl))+
  geom_point()

#What happens if you make a scatterplot of class vs drv? Why is the plot not useful? 
#It does not display data in a useful manner. There are better plots to use if you want to display class and drv frequency.

ggplot(data = mpg, mapping = aes(x = class, y = drv))+
  geom_point()

# Q2 Empty cells mean there is not any data that can be fitted in that category. 
ggplot(data = mpg) + 
  geom_point(mapping = aes(x = drv, y = cyl))



#Q3 First Set of code recreates a horizontal repsentation of the relaitonship between hwy and displ that is split into just the 3 drv classes
# The Second set does the same but instead of being horizaotnal, it is now vertical and by cyl. The "." is a placeholder for whatever axis needs it. 
ggplot(data = mpg) + 
  geom_point(mapping = aes(x = displ, y = hwy)) +
  facet_grid(drv ~ .)

ggplot(data = mpg) + 
  geom_point(mapping = aes(x = displ, y = hwy)) +
  facet_grid(. ~ cyl)

#Q4
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy))+
  geom_smooth(mapping = aes(x = displ, y = hwy), se = FALSE)

ggplot(data = mpg)+
  geom_smooth(mapping = aes(x = displ, y = hwy, linetype = drv ), se = FALSE)+
  geom_point(mapping = aes(x = displ, y = hwy))

ggplot(data = mpg)+
  geom_smooth(mapping = aes(x = displ, y = hwy, color = drv), se = FALSE)+
  geom_point(mapping = aes(x = displ, y = hwy, color = drv))

ggplot(data = mpg)+
  geom_smooth(mapping = aes(x= displ, y = hwy), se = FALSE)+
  geom_point(mapping = aes(x = displ, y = hwy, color = drv))

ggplot(data = mpg)+
  geom_smooth(mapping = aes(x = displ, y = hwy, linetype = drv), se = FALSE)+
  geom_point(mapping = aes(x = displ , y = hwy , color = drv))

ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy, color = drv))
             