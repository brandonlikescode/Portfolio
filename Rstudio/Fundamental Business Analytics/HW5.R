setwd("C:/Users/Brandon/Onedrive/Documents")
TechSalesReps <- read.csv("TechSalesReps.csv")
library(dplyr)

#Question 1 
Q1.1 <- min(TechSalesReps$Salary)
print(Q1.1)
Q1.2 <- max(TechSalesReps$Salary)
print(Q1.2)
Q1.3 <- median(TechSalesReps$Salary)
print(Q1.3)
Q1.4 <- mean(TechSalesReps$Salary)
print(Q1.4)
Q1.5 <- sd(TechSalesReps$Salary)
print(Q1.5)
#Question 2 
Q2 <- TechSalesReps %>%
       group_by(College) %>%
       summarise(AverageSalary = mean(Salary))
print(Q2)
#Question 3 
Q3 <- TechSalesReps %>%
       group_by(Sex) %>%
       summarise(
         AverageCustomerRating = mean(CustomerRating),
         AveraheSalary = mean(Salary))
print(Q3)               
#Question 4
ggplot(data = TechSalesReps) +
  geom_point(mapping = aes(x = Age, y = Salary)) +
  geom_smooth(mapping = aes(x = Age, y = Salary), se = FALSE)
#The older an employee gets the higher chance they have of getting a greater salary, the median peaks at late 40s.

#Question 5
ggplot(data = TechSalesReps) +
  geom_point(mapping = aes(x = Age, y = Salary, color = Sex)) +
  geom_smooth(mapping = aes(x = Age, y = Salary, color = Sex), se = FALSE)

#Males have a higher median salary compared to the female workers. 

#Question 6 
ggplot(data = TechSalesReps) +
  geom_boxplot(mapping = aes(x = Personality, y = Salary))

#Question 7 
Q7 <- TechSalesReps %>%
      filter(Salary == max(Salary)) %>%
      select(Sales_Rep_No, Sex, Salary)
print(Q7)

#Question 8
Q8 <- TechSalesReps %>%
      filter(Sex == "female") %>%
      arrange(desc(Salary)) %>%
      head(n = 5) %>%
      select(Sales_Rep_No, Sex, Salary)
print(Q8)

#Question 9 
Q9 <- TechSalesReps %>% 
      filter(Sex == "male", College == "No") %>%
      arrange(Age) %>%
      head(n = 3)%>%
      select(Sales_Rep_No, Sex, Age, College, Salary)
print(Q9)

#Question 10 
Q10 <- TechSalesReps %>%
       group_by(Personality) %>%
       summarise(AverageSalary = mean(Salary)) %>%
       arrange(desc(AverageSalary))
print(Q10)

#Question 11 
Q11 <- TechSalesReps %>%
  mutate(Experience_Score = Employment * Certificates) %>%
  arrange(desc(Experience_Score)) %>%
  head(n = 5) %>%
  select(Sales_Rep_No, Employment, Certificates, Experience_Score, Salary)
print(Q11)      

#Question 12
ggplot(data = TechSalesReps)+
  geom_point(mapping = aes(x = Age, y = Salary))+
  geom_smooth(mapping = aes(x = Age, y = Salary), se = FALSE)+
  facet_wrap(~College)
#Going to college shows higher maxes in term of salaries for all ages. 
#The average for salary increases from the age of mid 20s and starts to go down at mid 50s