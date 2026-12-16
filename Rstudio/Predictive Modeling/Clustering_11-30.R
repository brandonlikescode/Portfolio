rm(list = ls())

df <- read.csv('clustering_demo_R.csv')
set.seed(2026)

# creating 2 cluster using kmeans algorithm
emp_cluster <- kmeans(df[, 2:3], 2)

# assigning cluster values to df
df$cluster <- emp_cluster$cluster


###########
#clustering iris dataset
set.seed(2026)
iris_kmeans <- kmeans(iris[,1:4], 3)

# adding cluster level to iris data set
iris$cluster <- iris_kmeans$cluster

table(iris$Species, iris$cluster)


##################
rm(list=ls())
set.seed(2026)

mydata <- read.csv('studentkmeansdata.csv')

# selecting variables that are common words on their social media 
interests <- mydata[,5:40]

# scaling data 
interests_scaled <- data.frame(scale(interests))

# creating groups with 5 clusters 
set.seed(2026)
teen_clusters <- kmeans(interests_scaled, 5)

# evaluating clusters
teen_clusters$centers

#assignng cluster names
mydata$cluster <- teen_clusters$cluster

# number in each cluster
teen_clusters$size

# average age by clusters
tapply(mydata$age, mydata$cluster, mean)
