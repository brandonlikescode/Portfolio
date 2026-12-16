library(nnet)
rm(list = ls())

df <- read.csv('social_network_ads.csv')
df$User.ID <- NULL

df$Purchased <- as.factor(df$Purchased)

df[,2:3] <- scale(df[,2:3])

train <- df[1:300,]
test <- df[301:400,]

snann <- nnet(Purchased ~ .,
              data = train,
              size = 20,
              decay = 0.01,
              maxit = 100000,
              MaxNwts = 100000)

mypredict <- predict(snann, test[,1:3], type = 'class')

cm <- table('actual' = test[,4], 'preidcted' = mypredict)
cm

sum(diag(cm))/sum (cm)

# cm   preidcted
# actual  0  1
# 0 37  1
# 1 19 43
#accuracy for a size of 10 is 0.82 , size 15 is 0.79 , accuracy for size of 20 