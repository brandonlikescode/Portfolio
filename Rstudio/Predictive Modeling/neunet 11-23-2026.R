install.packages('nnet')
library(nnet)


dfr <- read.csv('wisc_bc_data.csv')


#removing ID variable and converting target to factor
dfr$id <- NULL
dfr$diagnosis <- as.factor(dfr$diagnosis)

#scaling numeric variables
dfr[,2:31] <- scale(dfr[,2:31])


#randomizing 
set.seed(2026)
df <- dfr[sample(nrow(dfr)),]

# partitioning data
train <- df[1:400,]
test <- df[401:569,]

# fitting neural network
cancernn <- nnet(diagnosis ~ .,
                 data = train,
                 size = 1, 
                 decay = 0.01,
                 maxit = 100000,
                 MaxNWts = 100000)
#predicting diganosis for test data
mypredict <- predict(cancernn, test [,2:31], type = 'class')

#accuracy 
cm <- table('actual' = test[,1], 'preidcted' = mypredict)
cm
sum(diag(cm))/sum (cm)

########################################
# neural network for concrete dataset
dfc <- read.csv('concrete.csv')

# scaling data
dfc[,1:8] <- scale(dfc[,1:8])

#partitioning data 
train <- dfc[1:800,]
test <- dfc[801:1030,]

# creating nnet model
concretenn <- nnet(strength ~ .,
                   data = train,
                   decay = 0.01,
                   size = 5,
                   maxit = 100000,
                   MaxNWts = 1000000, 
                   linout = TRUE)

mypredict <- predict(concretenn, test[,1:8])                   

cor(mypredict, test[,9])

#mean square error 
mean((mypredict - test[,9])^2)

# root mean square error 
sqrt(mean((mypredict - test[,9])^2))


##################
rm(list = ls())
dfi <- read.csv('insurance.csv')

# scaling only the numerical variables
dfi[,c(1,3,4)] <- scale (dfi[,c(1,3,4)])

#converting target variable to in 10000
dfi$charges <- dfi$charges/10000

#partitoning data

train <- dfi[1:1000,]
test <- dfi[1001:1338,]
#creating model
set.seed(2026)
insurancenn <- nnet(charges ~ .,
                    data = train,
                    size = 5, 
                    decay = 0.01,
                    linout = TRUE,
                    maxit = 100000,
                    MaxNWts =  100000)

mypredict <- predict(insurancenn, test[,1:6])
#correlation
cor(mypredict, test [,7])

mean((mypredict - test [,7])^2)
#rsme
sqrt(mean((mypredict - test [,7])^2))

################
df <- read.csv('social_network_ads.csv')
df$User.ID <- NULL

df$Purchased <- as.factor(df$Purchased)

df[,2:3] <- scale(df[,2:3])

train <- df[1:300,]
test <- df[301:400,]

snann <- nnet(Purchased ~ .,
              data = train,
              size = 10,
              decay = 0.01,
              maxit = 100000,
              MaxNwts = 100000)

mypredict <- predict(snann, test[,1:3], type = 'class')

cm <- table('actual' = test[,4], 'preidcted' = mypredict)
cm
sum(diag(cm))/sum (cm)
