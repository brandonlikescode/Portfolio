setwd("C:/Users/Brandon/OneDrive/Documents/")
my_data <- read.csv("airlinedelays.csv")
names(my_data) <- gsub("[_.]", "", names(my_data))
names(my_data) <- tolower(names(my_data))
my_data$elapsedtime <- as.numeric(gsub("\\$","",my_data$elapsedtime))
my_data$distance <- as.numeric(gsub("miles", "", my_data$distance))
plot(my_data$distance, my_data$elapsedtime,
     main = "Time vs Distance",
     xlab = "Distance (miles)",
     ylab = "Elapsed Time (minutes)",
     pch = 19,
     col = "blue")

boxplot(my_data$arrivaldelay ~ my_data$airline,
        main ="Arrial Delay Time",
        xlab =  "Airline",
        ylab = "Arrival Delay (minutes)",
        col = "lightblue",
        horizontal = TRUE,
        outline = FALSE)

hist(my_data$arrivaldelay,
     main = "Distribution of Arrival Delays",
     xlab = "Arrival Delay (minutes)",
     ylab = "Number of Flights",
     col = "darkblue",
     breaks = 30)

numeric_data <- my_data[sapply(my_data, is.numeric)]
numeric_means <- lapply(numeric_data, mean, na.rm = TRUE)
numeric_medians <- sapply(numeric_data, median, na.rm = TRUE)

#Typed Questions
#3. a columns = 29009 rows = 4
#3. b CHR = month, daysofweek, airline | INT = Daysofmonth, arrivaldelay |NUM = elapsedtime, distance
#4. a = American = 4390, Delta = 3788, Northwest = 3298, SouthWest = 9397, United = 3841, US Airways = 3755
#4. b = 9.594264
#4. c = 76.42017
#9. = tapply(my_data$arrivaldelay, my_data$airline, mean, na.rm = TRUE)
# American      Delta  Northwest  Southwest     United US Airways 
# 14.221907   6.494984  12.547908   5.433011  12.400417  11.594141 
#10. 
#tapply(
#  my_data$arrivaldelay[my_data$arrivaldelay > 0 & my_data$distance > 999],
#  my_data$airline[my_data$arrivaldelay > 0 & my_data$distance > 999],
#  mean,
#  na.rm = TRUE)
#)
#American      Delta  Northwest  Southwest     United US Airways 
#37.99161   27.52358   30.02632   25.22813   35.16921   33.90000
        

    
     
     