rm(list=ls())
library(tidyverse)

setwd("C:/Users/Brandon's Laptop/OneDrive/Documents")
mydata <- read.csv("salesdata.csv")

ggplot(data = mydata)+
  geom_smooth(mapping = aes(x = Product_Cost, y = Profit), se = FALSE)

ggplot(data = mydata)+
  geom_smooth(mapping = aes(x = Product_Cost, y = Revenue, color = Quarter), se = FALSE)




