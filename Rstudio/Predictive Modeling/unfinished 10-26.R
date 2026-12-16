rm(list = ls())
set.seed(2026)
install.packages('C50')
library(C50)

dfr <- iris[sample(nrow(iris)),]

trainingdata <- dfr[1:120, 1:4]
trainingcalss <- dfr[1:120, 1]
testingdata <- dfr [121:150, 5]
testingclass <- dfr [121:150, 5]

dt <- c5.0(trainingdata, trainingclass, trials = 10)
dtpredict <- preidct(dt, testingdata)
