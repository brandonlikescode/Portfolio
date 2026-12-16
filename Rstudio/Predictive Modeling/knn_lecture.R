rm(list=ls())
food <- c("grape","greenbean", "turnip", "orange")
sweetness <- c(8,3,3,7)
crunchiness <- c(5,7,6,3)
type <- c("fruit", 'vegtable', "vegtable", "fruit")
df <- data.frame(food, sweetness, crunchiness, type)

testdata <- data.frame("sweetness" = 6, "crunchiness" = 4)

install.packages("class")
library(class)



trainingdata <- df[,c(2,3)]
trainingclass <- df[,4]

tomato_knn <- knn(trainingdata, testdata, trainingclass, k = 2)
tomato_knn
