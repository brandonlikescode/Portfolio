rm(list=ls())
###Question A

library(class)

df <- read.csv('letterdata.csv')

df$letter <- as.factor(df$letter)

set.seed(555)
dfrandomized <- df[sample(nrow(df)),]

df_scaled <- data.frame(scale(dfrandomized[,2:17]))

trainingdata <- df_scaled[1:16000,]
testingdata <- df_scaled[16001:20000,]

trainingclass <- dfrandomized[1:16000, 1]
testingclass <- dfrandomized[16001:20000, 1]


knn_letter <- knn(trainingdata, testingdata, trainingclass, k = 1)

table1 <- table(testingclass, knn_letter)
table1

accuracy <- sum(diag(table1)) / sum(table1)
accuracy

#knn = 1 gives 0.95025, hence making it the biggest value
#knn = 5 gives 0.94275
#knn = 10 gives 0.93475
#knn = 15 gives 0.931

###Question B 
library("e1071")

mynb <- naiveBayes(trainingdata, trainingclass, laplace = 10)

mypredict <- predict(mynb, testingdata)

predict(mynb, testingdata, type = 'raw')

confusionmatrix <- table(
  'actual' = testingclass,
  'predicted' = mypredict)


accuracy <- sum(diag(confusionmatrix)) / sum(confusionmatrix)
print(accuracy) 
#accuracy for laplace = 1,5, and 10 is 0.64275

##Question 3 
rm(list=ls())

library(C50)

df <- read.csv('letterdata.csv')
df$letter <- as.factor(df$letter)

set.seed(555)
dfr <- df[sample(nrow(df)),]

trainingdata  <- dfr[1:16000, 2:17]
trainingclass <- dfr[1:16000, 1]
testingdata   <- dfr[16001:20000, 2:17]
testingclass  <- dfr[16001:20000, 1]

dt <- C5.0(trainingdata, trainingclass, trials = 20)

dtpredict <- predict(dt, testingdata)

conmx <- table(dtpredict, testingclass)
accuracy <- sum(diag(conmx))/ sum(conmx)
accuracy

#trial 1 is 0.8705
#trial 5 is 0.93075
#trial 10 is 0.9465
#trial 20 is 0.9545

##Question 4 
rm(list=ls())

df <- read.csv('whitewine.csv')
df$id <- NULL
df$quality <- as.factor(df$quality)

set.seed(555)
dfr <- df[sample(nrow(df)),]

trainingdata <- dfr[1:4000, 1:11]
trainingclass <- dfr[1:4000, 12]
testingdata <- dfr[4001:4898, 1:11]
testingclass <- dfr [4001:4898, 12]

dt <- C5.0(trainingdata, trainingclass, trials = 20)
dtpredict <- predict(dt, testingdata)

cm <- table(dtpredict, testingclass)
accuracy <- sum(diag(cm)) / sum(cm)
accuracy

#trial 1 accuracy is 0.5801782
#trial 5 accuracy is 0.6581292
#trial 10 accuracy is 0.6726058
#trial 20 accuracy is 0.6737194