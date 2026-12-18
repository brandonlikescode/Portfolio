# creating vectors for patient information
# question 1 
# answer 1: mean is 55
# creating vectors form patient information 

subject_name <- c("John Doe", "Jane Doe", "Steve Graves")
temperature <- c(98.1, 98.6, 101.4)
flu_status <- c(FALSE,FALSE, TRUE)
gender <- c("MALE", "FEMALE", "MALE")
blood <- factor(c("O", "AB", "A"))
symptoms <- factor(c("SEVERE", "MILD", "MODERATE"))

#creating data frame
pt_data <- data.frame(subject_name, temperature, flu_status, gender, blood, symptoms)

pt_data2 <- data.frame(temperature, flu_status)

pt_data3 <- data.frame(subject_name, blood, symptoms)

male_paitent <- pt_data[c(1,3), ]


# Create a subset for temperature less than 100

subset.data.frame(pt_data, temperature < 100)

#Create a subset for name and temperature of 
#FEMALE PAITENT

subset(pt_data, gender == "FEMALE", select = c(subject_name, temperature))


 

