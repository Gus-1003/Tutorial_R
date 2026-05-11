install.packages("ggplot2")
install.packages("psych")

library(ggplot2)
library(psych)

hist(descritiva.22$prova1, breaks = 30)### para continua 
boxplot(descritiva.22$prova1 ~ descritiva.22$sexo) ### para continua x categorica
plot(descritiva.22$prova1~descritiva.22$prova2) ### para duas continuas