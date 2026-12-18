library(tidyverse)
library(nycflights13)

#without pipe operator
my_carrier <- group_by(flights, carrier)
avg_delay <- summarise(my_carrier, avgdelay = mean(dep_delay, na.rm = TRUE))
sort_delay <- arrange(avg_delay, desc(avgdelay))
head(sort_delay, 5)

#with pipeoperator

flights%>%group_by(carrier) %>%
  summarise(avgdelay = mean(dep_delay, na.rm = TRUE))%>%
  arrange(desc(avgdelay)) %>% 
  head(5)
            

