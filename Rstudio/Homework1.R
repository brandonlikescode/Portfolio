#Question 1 

rm(list=ls())
df <- read.csv('DBQ real estate.csv')
df
names(df) <- c('indexno', 'town', 'saleprice', 'saledate', 'yearbuilt','lotarea', 'livingarea','attictype', 'bedrooms','ac','fireplace', 'style','assessedvalue')

df$saleprice <- gsub("[$, ]","",df$saleprice)
df$saleprice <- as.numeric(df$saleprice)


df$yearbuilt <- as.numeric(df$yearbuilt)

df$lotarea <- gsub("[,, ]","",df$lotarea)
df$lotarea <-as.numeric(df$lotarea)

df$livingarea <- gsub("[,, ]","", df$livingarea)
df$livingarea <- as.numeric(df$livingarea)

df$bedrooms <- as.numeric(df$bedrooms)

df$assessedvalue <- gsub("[$, ]", "", df$assessedvalue)
df$assessedvalue <- as.numeric(df$assessedvalue)
df

#Question 2 

myslr <- lm(saleprice ~ lotarea, data = df)
par(mfrow = c (2,2))
summary(myslr)
plot(myslr)
#is linear, trends downward with less values presented. 
myslr2 <- lm(saleprice ~ assessedvalue, data = df)
summary(myslr2)
plot(myslr2)
#is linear, trends downward with less values presented. 

#Question2.b

#myslr equation = 1.319e+05 + 1.696e+00 * lotarea
#myslr intercept = 1.696e+00 | myslr slope = 1.319e+05 | r2 = 0.3179

#myslr2 equation = -1.833e+04 + 1.243e+00 * assessedvalue
#myslr2 intercept = 1.243e+00 | myslr2 slope = -1.833e+04 | r2 = 0.5489

#myslr2 r2 would explain the variation better. slr2 has a r2 of 0.5489 comapred to slr r2 of 0.3179

#Question 2.c

newdata <-data.frame(lotarea = c(1005,2025,7895,6350, 13215))
predict(myslr, newdata)
#133596,135326,145284,142663,154310

#Question 2.d

myslr2d <- lm(saleprice ~ ac, data = df)
summary(myslr2d)
#equation = 83986 + 71310 * acyes | slope = 83986

#Question 2.e
summary(myslr)
#H0 = 0, H1 = 0 , P-value = <2e-16
#p<0.05, reject h0. There is a significant linear relationship betwwen lot area and sale price.

summary(myslr2)
#H0 = 0, H1 = 0,p-value = <2e-16
#p<0.05, reject h0. Significant linear relationship between assessed value and sale price.

#Question 3
ques3mlr <-lm(saleprice ~ lotarea + assessedvalue + ac, data = df)
summary(ques3mlr)

#Question 3.1
#equation = -1.714e+04 + 8.227e-01 + 1.097e+00 + 6.585e+04 + -1.117e+04 * assessedvalue * acyes
#r2 = 0.6333 and r2 adjusted = 0.6327

#Question 3.2
plot(ques3mlr)
#linearity = trends downwards, but around the 4th x tick spkies upwards, there is only one value at the end of the chart.no linearity
#normality = majoirty of points fall on the line, placement is tight.
#homoscedasticity = values are mostly in the lower left corner, with the line shooting upwards, similarly to the linearity chart.

#Question 3.3
summary(ques3mlr)
#interpect p-value = 0.0471
#lotarea p-value = -2e16
#assessedvalue p-value = 2e-16
#acNotgiven p-value = 3.45e-08
#acYes p-value = 0.2420

#acYes is the only coefficient that is not significant