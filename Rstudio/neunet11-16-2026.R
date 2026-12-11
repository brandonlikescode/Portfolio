rm(list = ls())

install.packages('neuralnet')
library(neuralnet)

x <- matrix(c(1,1,0,0,1,0,1,0), nrow = 4, ncol = 2)
y <- c(1,1,1, 0)

mydata <- data.frame(x1 = x[,1], x2 = x[,2], y = y)

and_nn <- neuralnet(y ~ ., data = mydata, hidden = c(5,3))
plot(and_nn)

predict(and_nn, x)



# Neural Network as Universal Function Approximator
rm(list = ls())

my_data <- read.csv('function.csv')

train <- my_data[1:150,]
test <- my_data[151:200,]

library(neuralnet)
mynn <- neuralnet(y ~ x, data = train, hidden = 5, stepmax = 1000000)

mypredict <- predict(mynn, data.frame(x1 = test[,1]))

data.frame(mypredict, test[,2])

#Neural Network vs Regression
rm(list = ls())
mydata <- read.csv('concrete.csv')
mydata[,1:8] <- scale(mydata[,1:8])

train <- mydata[1:800,]
test <- mydata[801:1030,]

set.seed(100)
myneunet <- neuralnet(strength ~ ., 
                       data = train,
                       hidden = 1,
                       stepmax = 1000000)
plot(myneunet)

mypredict <- predict(myneunet, test[,1:8])
data.frame(mypredict, test[,2])

#correlation as a prox for accuracy
cor(mypredict, test[,9])

#calculating accuracy using mean square error
mse <- mean((test[,9] - mypredict)^2)
rsme <- sqrt(mse)
rsme

#regression model
mylr <- lm(strength ~ ., data = train)


#Advertising 
rm(list = ls())
mydata <- read.csv('Advertising.csv')
mydata$market <- NULL
#scaling 
mydata[,1:3]<-  scale(mydata[,1:3])
mydata$TV <- mydata$TV/1000
train <- mydata[1:100,]
test <- mydata[101:200,]

set.seed(100)
mynn <- neuralnet(TV ~ ., 
                      data = train, 
                      hidden = 5,
                      stepmax = 10000000)
plot(mynn)

mypredict <- predict(mynn, test[,1:4])
cor(mypredict, test[,4])

mse <- mean((mypredict - test[,4])^2)
rsme <- sqrt(mse)
rsme
