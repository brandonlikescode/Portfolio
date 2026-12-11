df <- read.csv('chirps_temp.csv')

plot(y = df$temp, x = df$chirps_per_min)

mylr1 <- lm(chirps_per_min ~ temp, data = df)

summary(mylr1)

#regression equation cpm = -0.30914 + 0.21192 * temp
#intercept = 0.21192
#
newx <- data.frame(temp = c(90, 89, 87, 86, 84, 83, 82))

predict(mylr1, newx)
