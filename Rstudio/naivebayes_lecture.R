#creating data frame
food <- c('grapges', 'beans', 'potato', 'orange', 'tomato')

sweetness <- c(8, 3, 3, 7, 6)
cruchniness <- c(5, 7, 6, 3,4)
foodtype <- as.factor(c('fruit', 'vegetable', 'vegetable','fruit', 'fruit'))
mydata <- data.frame(food,sweetness, cruchniness, foodtype)


# partitioning into training and testing data 

trainingdata <- mydata[1:4, 2:3]
trainingclass <- mydata[1:4, 4]
testingdata <- mydata[5, 2:3]
testingclass <- mydata[5,4]

# install.packages("e1071")
library("e1071")

# creating naive bayes model 

mynb <- naiveBayes(trainingdata, trainingclass, laplace = 1)
predict(mynb, testingdata)


predict(mynb, testingdata, type = 'raw')


###################
rm(list = ls())
#naivebayes for iris dataset
# randomizing iris dataset

set.seed(12345)
mydata <- iris[sample(nrow(iris)), ]

#partitioning into training and testing dataset
trainingdata <- mydata[1:120, 1:4]
trainingclass <- mydata[1:120, 5]
testingdata <- mydata[121:150, 1:4]
testingclass <- mydata[121:150, 5]

mynb <- naiveBayes(trainingdata, trainingclass, laplace = 1)
mypredict <- predict(mynb, testingdata)
predict(mynb, testingdata, type = "raw")

#calculating accuracy 
confusionmatrix <- table('actual' = testingclass, 'predicted' = mypredict)
sum(diag(confusionmatrix)) / sum(confusionmatrix)

#naivebayes for titanic
rm(list=ls())
df <- read.csv('titanic.csv')

# removing identity variables 
df[c('Passengerid', 'Name', 'Ticket', 'Cabin')] <- NULL

#removing rows with missing values
df <- na.omit(df)

#converting variables into factors
df[c('Survived', 'Pclass', 'Sex', 'Embarked')] <-
  lapply(df[c('Survived', 'Pclass', 'Sex', 'Embarked')], as.factor)

#df$Survived <- as.factor(df$Survived)

#randomizing the dataset

set.seed(12345)
mydata <- df[sample(nrow(df)),]

#partioning into training and testing data
trainingdata <- mydata[1:600, 2:8]
trainingclass <- mydata [1:600, 1]
testingdata <-  mydata[601:714, 2:8]
testingclass <- mydata[601:714, 1]


#creating naive bayes model for predicitng survival

titanicnb <- naiveBayes(trainingdata, trainingclass, laplace = 1)
mypredict <- predict(titanicnb, testingdata)

#calculating accuracy
cm <- table("actual" = testingclass, "predicted" = mypredict)
sum(diag(cm))/ sum(cm)
#broken