

Name <- c("Emma","Pat","Peter","Jennifer","Joey")
Height<- c(64,70,72,65,68)
Weight<- c(130,170,165,135,150)
Gender <- c("FEMALE", "MALE","MALE", "FEMALE", "MALE")
isMarried<- c(TRUE,TRUE,FALSE,FALSE,TRUE)

biodata <- data.frame(Name, Height, Weight, Gender, isMarried)


#subset(biodata, Name == "Peter", select = c (Name, Height, Gender))

#subset(biodata, isMarried == TRUE, select = c(Name, Gender))

#subset(biodata, Height > 66, select = c(Name, Weight, isMarried))

#subset(biodata, Gender == "FEMALE", select = c(Name, Gender, isMarried))

#subset(biodata, Gender == "MALE", select = c(Name, Weight))

#subset(biodata, Height >= 65 & Height <= 70, select = c(Name, Height))


