setwd("C:/Users/Brandon/OneDrive")
my_data <- read.csv("hw3data_new.csv")

names(my_data) <- c("town", "salesprice", "lotarea", "AC")
my_data$salesprice <- (gsub("[$, ]","",my_data$salesprice))
my_data$lotarea <- (gsub("[$, ]", "",my_data$lotarea))

my_data$salesprice <- as.numeric(my_data$salesprice)

ans4 <- subset(my_data, town == "Unknown")
nrow(ans4)

#Question 5 answer
ans5 <- subset(my_data, town == "DUBUQUE" & (AC == "No" | AC == "Unknown"))
nrow(ans5)  

#Question 6 answer
ans6 <- subset(my_data, town == "DUBUQUE" & AC == "Yes" & lotarea > 10000)
nrow(ans6)              

#Question 7 answer
ans7 <- subset(my_data, town == "DUBUQUE" & lotarea < 5000)
median(ans7$salesprice)

#Question 8 answer
ans8 <- subset(my_data, town != "DUBUQUE" & lotarea > 10000)
ans8$salesprice <- as.numeric(ans8$salesprice)
mean(ans8$salesprice, na.rm = TRUE)

#Question 9 answer
my_data$salesprice <- gsub("[$,]","", my_data$salesprice)
my_data$salesprice <- as.numeric(my_data$salesprice)

boxplot(my_data$salesprice ~ my_data$AC,
        main = "Sales Price of Dubuque Homes per AC Status",
        xlab = "Sale Price($)",
        ylab = "AC Status",
        col = "blue",
        horizontal = TRUE)

#Yes has the higher average in sales price, and out has the most extreme outline.
#No has the lowest average and least extreme outline
#unknown is the common average between all three. 

#Question 10 
plot(my_data$lotarea, my_data$salesprice,
     main = "Scatterplot of sales & lot area",
     xlab = "Sales Price",
     ylab = "Lot Area",
     col = "blue")
        
        
          