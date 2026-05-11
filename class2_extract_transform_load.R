install.packages("ggplot2")
install.packages("psych")

library(ggplot2)
library(psych)

setwd("C:\Users\ariog\Downloads\r_pratica")

iris_df <- read.csv("iris.csv", sep = ";", na.strings = "", dec = ",")
head(iris)
tail(iris)
View(iris)

str(iris)
summary(iris)

class(iris$Species)
class(iris$Sepal.Length)

iris_df <- read.csv("iris.csv", sep = ";", na.strings = "", dec = ",")

iris$Sepal.Length

iris[iris$Species == "setosa", ]

iris$Area <- iris$Sepal.Length * iris$Sepal.Width

head(iris)

iris$Species <- as.factor(iris$Species)