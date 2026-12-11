# Question 1 
rm(list = ls())
library(nnet)
df <- read.csv('glasstwo.csv')

df$type <- as.factor(df$type)

df[,1:9] <- scale(df[,1:9])
set.seed(12345)
dfs <- df[sample(nrow(df)),]

train <- dfs[1:120,]
test <- dfs[121:146,]

glassnn <- nnet(type ~ .,
            data = train,
            size = 25,
            decay = 0.01,
            maxit = 100000,
            MaxNwts = 100000)
pred <- predict(glassnn, df[,1:9], type = 'class')
cm <- table ('actual' = df [,10], 'predicted' = pred)
cm
accuracy <- sum(diag(cm)) / sum(cm)
accuracy
#accuracy for size 1 is 0.773
#accuracy for size 10 is 0.965
#accuracy for size 25 is 0.972
#q1b
library(class)

trainingdata <- dfs[1:120,1:9]
trainingclass <- dfs[1:120, 10]
testingdata <- dfs[121:146, 1:9]
testingclass <- dfs[121:146, 10]

predict2 <- knn(trainingdata, testingdata, trainingclass, k = 10)
predict2

#Question 2 
rm(list = ls())
df <- read.csv('realestate.csv')
df$salesprice <- as.factor(df$salesprice)

df[,2:5] <- scale(df[,2:5])
set.seed(12345)

dfs <- df[sample(nrow(df)),]

train <- dfs[1:1500,]
test <- dfs[1501:1902,]

realestatenn <- nnet(salesprice ~ .,
                 data = train,
                 hidden = 3,
                 decay = 0.01,
                 maxit = 100000,
                 MaxNwts = 100000)
#Question 3 
rm(list = ls())
df <- read.csv('wholesale_customer_data.csv')
set.seed(12345)

data <- df[,-(1:4)]

scaled <- data.frame(scale(df))

km <- kmeans(scaled, 3)
km$centers
km$size
data$cluster <- km$cluster
table(data$detergents, data$cluster)
tapply(data$detergents, data$cluster, mean)

avg <- tapply(data$detergents, data$cluster, mean)
as.numeric((which.max(avg)))
as.numeric((which.min(avg)))

rownames(data)[data$cluser == 3]
data[data$detergents == '']