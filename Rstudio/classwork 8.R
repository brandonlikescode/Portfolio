rm(list = ls())
df <- read.csv('wisc_bc_data.csv')

#removing index variable 
df$id <- NULL

df$diagnosis <- as.factor(df$diagnosis)

set.seed(100)
dfrandomized <- df[sample(nrow(df)),]

df_scaled <- data.frame(scale(dfrandomized[,2:30]))

trainingdata <- df_scaled[1:400,]
trainingclass <- dfrandomized[1:400,31]
testingdata <- df_scaled[401:569,]
testingclass <- dfrandomized[401:569,31]

knn_wisc <- knn(trainingdata, testingdata, trainingclass, k = 30)

mytable <- table(testingclass, knn_wisc)
mytable

accuracy <- sum(diag(mytable)) / sum(mytable)
accuracy
#k = 20 accuracy is 0.00591716
#k = 5 accuracy is 0.005991716
#k = 10 accuracy is 0.00591716
#k = 30 accuracy is 0

#accuracy does not change between 5:20, and for 30 is 0 (more than likely a fault on my end)