rm(list=ls())
df <- read.csv('insuranceone.csv')
df
names(df) <- c('age', 'gender', 'bmi', 'children', 'smoker', 'region', 'expense')

df$expense <- gsub("[$, ]","", df$expense)
df$expense <- as.numeric(df$expense)


df$bmi <- gsub('[$, ]', "", df$bmi)
df$bmi <- as.numeric(df$bmi)

mylr <-  lm(expense ~ bmi, data = df)
summary(mylr)
#regression equation = 1178.18 + 394.33 * bmi
#intercept = 394.33
par(mfrow = c (2,2))
plot(mylr)

#linearity = trendline is down, there seems to be a lot of outliers but the trend still continues to go down after about 12000
#normaility = trendline goes up along with the plots
#Homoscedasticity = continues to go up overtime, trendline goes up as well. 
  