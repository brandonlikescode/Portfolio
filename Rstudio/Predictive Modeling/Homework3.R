#Question 1 
rm(list = ls())

library(nnet)

df <- read.csv('banknote_authentication.csv')

df$Class <- as.factor(df$Class)

df[,1:4] <- scale(df[,1:4])

set.seed(12345)
dfs <- df[sample(nrow(df)),]

train <- dfs[1:1097,]
test <- dfs[1098:1372,]

#size 2
banknotenn2 <- nnet(Class  ~ .,
                   data = train,
                   size = 2,
                   decay = 0.01,
                   maxit = 100000,
                   MaxNwts = 100000)

predict2 <- predict(banknotenn2, test[,1:4], type = 'class')

cm2 <- table('actual' = test[,5], 'predicted' = predict2)
cm2
accuracy2 <- sum(diag(cm2))/sum(cm2)
accuracy2
#accuracy for size 2 is 0.996
#size 4
banknotenn4 <- nnet(Class  ~ .,
                    data = train,
                    size = 4,
                    decay = 0.01,
                    maxit = 100000,
                    MaxNwts = 100000)

predict4 <- predict(banknotenn4, test[,1:4], type = 'class')

cm4 <- table('actual' = test[,5], 'predicted' = predict4)
cm4
accuracy4 <- sum(diag(cm4))/sum(cm4)
accuracy4
#accuracy for size 4 is 1 
#size 6 
banknotenn6 <- nnet(Class  ~ .,
                    data = train,
                    size = 6,
                    decay = 0.01,
                    maxit = 100000,
                    MaxNwts = 100000)

predict6 <- predict(banknotenn6, test[,1:4], type = 'class')

cm6 <- table('actual' = test[,5], 'predicted' = predict6)
cm6
accuracy6 <- sum(diag(cm6))/sum(cm6)
accuracy6
#accuracy for size 6 is 1 as well

#Question 2 
rm(list = ls())
library(nnet)
df <- read.csv('online_shoppers_hw1.csv')

df$Month <- as.factor(df$Month)
df$VisitorType <- as.factor(df$VisitorType)
df$Weekend <- as.factor(df$Weekend)
df$Revenue <- as.factor(df$Revenue)

df[,1:4] <- scale(df[,1:4])
set.seed(12345)
dfs <- df[sample(nrow(df)),]

train <- dfs[1:9864,]
test <- dfs[9865:12330,]

onlineshoppersnn <- nnet(Revenue ~ .,
                         data = train,
                         size = 2,
                         decay = 0.01,
                         maxit = 100000,
                         MaxNwts = 100000)

predict2 <- predict(onlineshoppersnn, test[,1:8],type = 'class' )
cm2 <- table('actual'= test[,8], 'predicted' = predict2 )
cm2
accuracy2 <- sum(diag(cm2))/ sum (cm2)
accuracy2
#accuracy for size 2 is 0.851
#size 4
onlineshoppersnn4 <- nnet(Revenue ~ .,
                         data = train,
                         size = 4,
                         decay = 0.01,
                         maxit = 100000,
                         MaxNwts = 100000)

predict4 <- predict(onlineshoppersnn4, test[,1:8],type = 'class' )
cm4 <- table('actual'= test[,8], 'predicted' = predict4 )
cm4
accuracy4 <- sum(diag(cm4))/ sum (cm4)
accuracy4
#accuracy for size 4 0.850
#size 6 
onlineshoppersnn10 <- nnet(Revenue ~ .,
                          data = train,
                          size = 10,
                          decay = 0.01,
                          maxit = 100000,
                          MaxNwts = 100000)

predict10 <- predict(onlineshoppersnn10, test[,1:8],type = 'class' )
cm10 <- table('actual'= test[,8], 'predicted' = predict10 )
cm10
accuracy10 <- sum(diag(cm10))/ sum (cm10)
accuracy10
# accuracy for size 10 is 0.846
#Question 3 
rm(list = ls())
df <- read.csv('airfoil_self_noise.csv')


df[,1:5] <- scale(df[,1:5])
set.seed(12345)
dfs <- df[sample(nrow(df)),]

train <- dfs[1:1202,]
test <-  dfs[1203:1503,]

selfnoisenn <- nnet(Sound_Pressure_dB ~ .,
                    data = train,
                    size = 2,
                    linout = TRUE,
                    decay = 0.01,
                    maxit = 100000,
                    MaxNwts = 100000)
predict <- predict(selfnoisenn, test[,1:6])
rsme <- sqrt (mean((test$Sound_Pressure_dB - predict)^2))
rsme
#rsme is 3.798
selfnoisenn5 <- nnet(Sound_Pressure_dB ~ .,
                    data = train,
                    size = 5,
                    decay = 0.01,
                    linout = TRUE,
                    maxit = 100000,
                    MaxNwts = 100000)
predict5 <- predict(selfnoisenn5, test[,1:6])
rsme5 <- sqrt (mean((test$Sound_Pressure_dB - predict5)^2))
rsme5
#rsme for this is 2.684
selfnoisenn10 <- nnet(Sound_Pressure_dB ~ .,
                     data = train,
                     size = 10,
                     decay = 0.01,
                     linout = TRUE,
                     maxit = 100000,
                     MaxNwts = 100000)
predict10 <- predict(selfnoisenn10, test[,1:6])
rsme10 <- sqrt (mean((test$Sound_Pressure_dB - predict10)^2))
rsme10
#rsme for this is 2.410
#Question 4 
rm(list = ls())

set.seed(12345)
df <- (USArrests)

usakmeans <- kmeans(USArrests, 5)
USArrests$cluster <- usakmeans$cluster

avgmurder <- tapply(USArrests$Murder, USArrests$cluster, mean)
avgmurder

highcluster <- as.numeric(names(which.max(avgmurder)))
lowcluster <- as.numeric(names(which.min(avgmurder)))

rownames(USArrests)[USArrests$cluster == highcluster]
#"Arizona"        "Florida"        "Maryland"      
#"New Mexico"     "North Carolina" "South Carolina"
rownames(USArrests)[USArrests$cluster == lowcluster]
#Hawaii"        "Iowa"          "Maine"        
# "Minnesota"     "New Hampshire" "North Dakota" 
# "South Dakota"  "Vermont"       "West Virginia"
# "Wisconsin"    