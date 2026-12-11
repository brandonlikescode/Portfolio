#Q1
rm(list = ls())
df <- read.csv('exam_2_data.csv')
df$adiposity <- as.factor(df$adiposity)
df$id <- NULL

set.seed(12345)
dfr <-df[sample(nrow(df)),]

trainingdata <- dfr[1:200, 1:13]
trainingclass <- dfr [1:200, 14]
testingdata <- dfr [201:252, 1:13]
testingclass <- dfr[201:252, 14]

#knn
df_scaled <- data.frame(scale(dfr[, 1:13]))
trainingdataknn <- df_scaled[1:200,]
testingdataknn <- df_scaled[201:252,]
predknn <- knn(trainingdataknn, testingdataknn, trainingclass, k = 20)

cmknn <- table(actual = testingclass, 'predicted' = predknn)
cmknn
accuracy <- sum(diag(cmknn))/sum(cmknn)
accuracy

#knn 1 accuracy is 0.7884615
#knn 10 accuracy is 0.8269231
#knn 14 accuracy is 0.8653846
#knn 20 accuracy is 0.8653846

#naiveBayes
nb <- naiveBayes(trainingdata, trainingclass, laplace = 5)
prednb <- predict(nb, testingdata)
predict(nb,testingdata, type = 'raw')

cmnb <- table('actual' = testingclass, "predcted" = prednb)
cmnb
accuracy <- sum(diag(cmnb))/sum(cmnb)
accuracy

#laplace 0,1, and 5 accuracy is 0.7307692

#decision tree 
dt <- C5.0(trainingdata, trainingclass, trials = 50)
pred <- predict(dt,testingdata)
pred

cmdt <- table('actual' = testingclass, 'predicted' = pred)
cmdt
accuracy <- sum(diag(cmdt))/sum(cmdt)
accuracy

# trial = 1 is .8653846
# trial = 10 is .8461538
# trial = 20 is .8269231
# trial = 50 is .8654846

#decision tree is the best algorithm I applied as it has various answers for its different trials and has more variation

#Q2
rm(list = ls())
df<- read.csv('diamond.csv')
df$price_category <- as.factor(df$price_category)

dfr <-df[sample(nrow(df)),]

trainingdata <- dfr[1:20000, 1:9]
trainingclass <- dfr [1:20000, 10]
testingdata <- dfr [20001:29829, 1:9]
testingclass <- dfr[20001:29829, 10]

dt2 <- C5.0(trainingdata, trainingclass, trials = 100)
pred <- predict(dt2,testingdata)
pred

cmdt2 <- table('actual' = testingclass, 'predicted' = pred)
cmdt2
accuracy <- sum(diag(cmdt2))/sum(cmdt2)
accuracy

#trial 1 equals to 0.9959304
#trial 5 equals to 0.9963374
#trial 10 equals to 0.997253
#trial 20 equals to 0.9974565
#trial 50 equals to  0.9975582
#trial 100 equals to 0.99766