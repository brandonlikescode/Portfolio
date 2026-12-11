rm(list=ls())
library(tidyverse)

ggplot(data = mpg)+
   geom_point(mapping = aes(x = displ, y = hwy))

ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy), color = "blue")

ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy, shape = class))

ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy))+
  facet_wrap(~class)

ggplot(data = mpg)+
  geom_smooth(mapping = aes(x =displ, y = hwy))+
  geom_point(mapping = aes(x = displ, y = hwy))

ggplot(data = mpg)+
  geom_smooth(mapping = aes(x = displ, y = hwy))

ggplot(data = mpg)+
  geom_smooth(mapping = aes(x = displ, y = hwy), se = FALSE, method= lm)

ggplot(data = mpg)+
  geom_smooth(mapping = aes(x = displ, y = hwy, linetype =drv), se = FALSE)

ggplot(data = mpg)+
  geom_smooth(mapping = aes(x = displ, y = hwy, color = drv), se = FALSE)+ 
  geom_point(mapping = aes(x = displ, y = hwy, color = drv))
##
ggplot(data = mpg)+
  geom_boxplot(mapping = aes(y = hwy))

ggplot(data = mpg, mapping = aes(y = hwy, fill = drv))+
  geom_boxplot()
###
ggplot(data = mpg, mapping = aes (x = hwy))+
  geom_histogram()

ggplot(data = mpg, mapping = aes (x = hwy, fill = drv))+
  geom_histogram()
###
ggplot(data = mpg, mapping = aes(x = class ))+
  geom_bar()
