rm(list = ls())
library(nnet)

df <- read.csv('Maternal Health Risk Data Set.csv')

df$RiskLevel <- as.factor(df$RiskLevel)

df[,1:6] <- scale(df[,1:6])

set.seed(2026)
dft <- df[sample(nrow(df)),]

training <- dft[1:800,]
testing <- dft[801:1014,]

Healthrisknn <- nnet(RiskLevel ~.,
                     data = training,
                     size = 10,
                     decay = 0.01,
                     maxit = 1000000,
                     MaxNwts = 1000000,
                     linout = TRUE)

mypredict <- predict(Healthrisknn, testing [,1:6], type = 'class')

cmx <- table('actual' = testing[,7], 'predicted' = mypredict)
cmx

accuracy <- sum(diag(cmx))/sum(cmx)
accuracy