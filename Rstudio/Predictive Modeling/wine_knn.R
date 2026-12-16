rm(list = ls())
df <- read.csv('white_wine_data.csv')

#removing index variable
df$wine_number_index <- NULL
#converting target variable into factor 
df$quality <- as.factor(df$quality)

#randomizing data 
set.seed(100)
dfrandomized <- df[sample(nrow(df)),]

#scailing data 
df_scaled <- data.frame(scale(dfrandomized[,1:11]))

# partition data into training and testing 
trainingdata <- df_scaled[1:4000,]
trainingclass <- dfrandomized[1:4000,12]
testingdata <- df_scaled[4001: 4898,]
testingclass <- dfrandomized[4001:4898,12,]

#creating knn model 
library(class)
knnwine <- knn(trainingdata, testingdata, trainingclass, k = 63)
#sqrt(4000) = k
#calculating accuracy 
mytable <- table(testingclass, knnwine)
mytable 

accuracy <- sum(diag(mytable)) / sum(mytable)
accuracy
