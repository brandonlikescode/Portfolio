setwd("C:/Users/Brandon's Laptop/OneDrive/Documents")

my_data <- read.csv("Balance_new.csv")
#removing symbols and converting to numeric type

names(my_data) <- c("age", "gender", "income", "balance")

my_data$income <- (gsub("[$, ]","",my_data$income))
my_data$balance <- (gsub("[$, ]","", my_data$balance))

my_data$income <- as.numeric(my_data$income)


ansa <- my_data[my_data$gender == "Female", ]
nrow(ansa)
#Use the != operator to create subset of female employees
ansa_2 <- my_data[my_data$gender != "Male", ]
nrow(ansa_2)


# Age <= 25
ansb <- my_data[my_data$age <= 25, ]
nrow(ansb)

# Balance > 1000 ## Mean of subset
ansc <- my_data[my_data$balance > 1000, ]
nrow(ansc)
mean(ansc$age)

#All feamle & age <=25 
ansd <- my_data[my_data$gender == "Female" & my_data$age <= 25,]

#All female | age <=25

anse <- my_data[my_data$gender == "Female" | my_data$age <=25,]

# All Female & Male age <= 25 & Balance > 5000
my_data[my_data$gender == "Female" & my_data$age <= 25 & my_data$balance > 5000,]

### using subset () command
# All Female
ansa <- my_data[my_data$gender == "Female",]
ans1 <- subset(my_data, gender == "Female")

# Either
# (Female & Age <= 25) OR (Male % >= 25)
subset(my_data, (gender == "Female" & age <= 25)| (gender == "Male" & age >=25))





# (Age < 30 or Age > 60) and
# (Income < 50000) and
# Balance > 1000

myclasswork1 <- subset(my_data, (age < 30 | age > 60) & (income < 50000) & (balance > 1000))

#Mean age of employee who satisfies the conditions given in 1 above

mean(myclasswork1$age)
















