rm(list = ls())
df <- read.csv('bodymetrics.csv')

#Question 1 
names(df) <- c('adipositypercentage', 'ageyears', 'weightlbs', 'heightinches', 'neckcircumference', 'chestcircumference', 'abdomencircumference', 'hipcircumference', 'thighcircumference', 'kneecircumference','anklecircumference','bicepsextendedcircumference', 'forearmcircumference','wristcircumference')

df$adipositypercentage <- gsub("[%, ]", "", df$adipositypercentage)
df$adipositypercentage <- as.numeric(df$adipositypercentage)

df$ageyears <- as.numeric(df$ageyears)
df$weightlbs <- as.numeric(df$weightlbs)

df$neckcircumference <- gsub("[cm, ]", "", df$neckcircumference)
df$neckcircumference <- as.numeric(df$neckcircumference)

df$chestcircumference <- gsub("[cm, ]", "", df$chestcircumference)
df$chestcircumference <- as.numeric(df$chestcircumference)

df$abdomencircumference <- gsub("[cm, ]","", df$abdomencircumference)
df$abdomencircumference <- as.numeric(df$abdomencircumference)

df$hipcircumference <- gsub("[cm, ]","", df$hipcircumference)
df$hipcircumference <- as.numeric(df$hipcircumference)

df$thighcircumference <- gsub("[cm, ]","", df$thighcircumference)
df$thighcircumference <- as.numeric(df$thighcircumference)

df$kneecircumference <- gsub("[cm, ]","", df$kneecircumference)
df$kneecircumference <- as.numeric(df$kneecircumference)

df$anklecircumference <- gsub("[cm, ]","", df$anklecircumference)
df$anklecircumference <- as.numeric(df$anklecircumference)

df$bicepsextendedcircumference <- gsub("[cm, ]","", df$bicepsextendedcircumference)
df$bicepsextendedcircumference <- as.numeric(df$bicepsextendedcircumference)

df$forearmcircumference <- gsub("[cm, ]","", df$forearmcircumference)
df$forearmcircumference <- as.numeric(df$forearmcircumference)

df$wristcircumference <- gsub("[cm, ]","", df$wristcircumference)
df$wristcircumference <- as.numeric(df$wristcircumference)

#Question2 

plot(x = df$neckcircumference, y = df$adipositypercentage)
plot(x = df$abdomencircumference, y = df$adipositypercentage)

#yes the more that adipositypercentage increases the x values does as well, for neck cricum it was more spread out comapred to abdomen

model <- lm(neckcircumference ~ adipositypercentage, data = df)
model2 <- lm(abdomencircumference ~ adipositypercentage, data = df)

summary(model)
#model 1 equation = 35.26290 +  0.14250 * adipositypercentage, intercept = 35.26298, r2 = 0.2407

summary(model2)
#model2 equation = 72.4839 + 1.0481 * adipositypercentage, intercept = 1.0481, r2 = 0.6617

x <- data.frame(x = c(69.4, 84.5, 90.9, 99.3, 148.1))

predict(model, x)


#Question 4 
model9 <- lm(adipositypercentage ~ ageyears + weightlbs, data = df)
summary(model9)

#regression equation = -21.1676 + 0.1988 + 0.1755 *ageyears
#intercept = -21.1676

plot(model9)

#lineraity = not linear, as it goes up as values on the chart increases, goes down when only one value is present below the line
#homosecdasticity = linear, goes up as the values increase well
#normality = not linear, as chart one, line goes up as value increases, but after 17ish the line goes up and down. 
summary(model9)
model11 <- lm(adipositypercentage ~ ageyears, data = df)
model13 <- lm(adipositypercentage ~ weightlbs, data = df)
summary(model11)              
summary(model13)
#model11 is not bigger than 0.05, reject the null hypo
#model12 is not bigger than 0.05, reject the null hypo, neither of the relationships are linear as both of their p-values are not above 0.05