rm(list=ls())
mydata <- iris

#randomizing data
set.seed(100)
mydata_randomized <- mydata[sample(nrow(mydata)),]

#scaling dataset
mydata_scaled <- data.frame(scale(mydata_randomized[,1:4]))

#partitioning data into training and testing class
trainingdata <- mydata_scaled[1:120,]
trainingclass <- mydata_randomized[1:120,5]
testingdata <- mydata_scaled[121:150,]
testingclass <- mydata_randomized[121:150,5]

#creatong knn model
knn_iris <- knn(trainingdata, testingdata, trainingclass, 20)
#sqrt(120)

#calculating accuracy 
mytable <- table(testingclass, knn_iris)

accuracy <- sum(diag(mytable)) / sum(mytable)
accuracy
