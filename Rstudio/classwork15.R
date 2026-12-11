rm(list = ls())
set.seed(12345)

data <- read.csv('114_congress-2.csv')

votes <- data[,-(1:3)]
votesscaled <- data.frame(scale(votes))

set.seed(12345)
senators <- kmeans(votesscaled, 2)

senators$centers

data$cluster <- senators$cluster

senators$size
#57 43

table(data$party, data$cluster)
#   1  2
#D  3 41
#I  0  2
#R 54  0

swap1 <- data[data$party == 'D' & data$cluster == 1, c('name', 'party', 'cluster')]
#no republicans were placed in the first cluster
swap2 <- data[data$party == 'R' & data$cluster == 2, c('name', 'party', 'cluster')]
#three democratic senators were placed in cluster 2 
swapI <- data[data$party == 'I', c('name', 'party', 'cluster')]
# 2 independent senators but they end up in cluster 2 with democratic senators
