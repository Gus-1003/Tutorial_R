# how to install a new package # run this only once
install.packages("dplyr")
install.packages("ggplot2")
install.packages("lme4")
install.packages("lmerTest")
install.packages("data.table")
install.packages("fields")
install.packages("tapply")#package ‘tapply’ is not available (for R version 4.0.2)
install.packages("psych")
install.packages("car")
install.packages("MASS")
install.packages("vegan") ### VIF
install.packages("foreign") ### VIF
install.packages("FactoMineR")# for PCA
install.packages("vcd") ### for curve definition (data distribution)
install.packages("fitdistrplus") ### for curve definition (data distribution)


###############################
## ativando pacotes

library(dplyr)
library(ggplot2)
library(lme4)
library(lmerTest)
library(data.table)
library(fields)
library(psych)
library(car)
library(MASS)
library(vegan) ## VIF
library(foreign) ### VIF
library(FactoMineR)# for PCA
library(gam)
library(vcd)
library(MCMCglmm)
library(fitdistrplus)
library(emmeans)
library(magrittr)


#################################


setwd("C:\Users\ariog\Downloads\r_pratica")

descritiva.22 <- read.csv("desc22.csv", sep = ";", na.strings = "", dec = ",")
descritiva.22<- as.data.table(descritiva.22) # make your Ground data.frame also a data.table
summary(descritiva.22)

##############
descritiva.22$sexo<-as.factor(descritiva.22$sexo)
descritiva.22$turma<-as.factor(descritiva.22$turma)
descritiva.22$turno<-as.factor(descritiva.22$turno)
descritiva.22$prova1<-as.numeric(descritiva.22$prova1)
descritiva.22$prova2<-as.numeric(descritiva.22$prova2)
descritiva.22$prova3<-as.numeric(descritiva.22$prova3)
descritiva.22$prova4<-as.numeric(descritiva.22$prova4)
descritiva.22$media<-as.numeric(descritiva.22$media)


#########
summary(descritiva.22)0
summary(descritiva.22$sexo)
summary(descritiva.22$turma)
prop.table(table(descritiva.22$turma))
stats(descritiva.22$prova1)
describe(descritiva.22$prova1)# para variáveis continuas
describe(descritiva.22$prova1)


hist(descritiva.22$prova1, breaks = 30)### para continua 
boxplot(descritiva.22$prova1 ~ descritiva.22$sexo) ### para continua x categorica
plot(descritiva.22$prova1~descritiva.22$prova2) ### para duas continuas


shapiro.test(descritiva.22$media)

qqnorm(descritiva.22$media)
qqline(descritiva.22$media)

descdist(descritiva.22$media, discrete = F, boot=500) 

Ord_plot(descritiva.22$media)

###############################################
standardize <- function (x) {(x - mean(x)) / sd(x)}

descritiva.22[, c("Zprova.1", "Zprova.2", "Zprova.3",
				  "Zprova.4", "Zmedia.geral") :=
			  	lapply(.SD, standardize), 
			  .SDcols = c(3, 4, 5, 6, 7)]


descritiva.22$Zzprova.3 <- scale(descritiva.22$prova3)
descritiva.22$Zzprova.1 <- scale(descritiva.22$prova1)

shapiro.test(descritiva.22$Zzprova.3)

qqnorm(descritiva.22$Zzprova.3)
qqline(descritiva.22$Zzprova.3)


#####################
###BINOMIAL#####

binom.test(115, 200, p = 0.5,
           alternative = c("two.sided", "less", "greater"),
           conf.level = 0.95)

### p nao precisa ser sempre 0.5...### 

binom.test(9, 24, p = 0.16,
           alternative = c("two.sided", "less", "greater"),
           conf.level = 0.95)

binom.test(1, 19, p = 0.16,
           alternative = c("two.sided", "less", "greater"),
           conf.level = 0.95)


binom.test(32, 80, p = 0.30,
           alternative = c("two.sided", "less", "greater"),
           conf.level = 0.95)


### chi quadrado matrix 1x n


gene <- c(7, 10, 3)
chisq.test(gene, p = c(1/4, 1/2, 1/4))

chi2 <- chisq.test(gene, p = c(1/4, 1/2, 1/4))
chi2$expected
chi2


### chi quadrado matrix n x n

chi2 <- read.csv("chi2retino.csv", sep = ";", na.strings = "", dec = ".") #retinopatia
chi2<- data.frame(chi2[,-1], row.names=chi2[,1])
as.matrix(chi2)
chisq.test(chi2)
res2 <- chisq.test(chi2)
res2
res2[["stdres"]]


chi4 <- read.csv("chi4.csv", sep = ";", na.strings = "", dec = ".") ##arco e flecha
chi4<- data.frame(chi4[,-1], row.names=chi4[,1])
as.matrix(chi4)
chisq.test(chi4)
res4 <- chisq.test(chi4)
res4[["expected"]]
res4[["stdres"]]

chi3 <- read.csv("chi3(nxn).csv", sep = ";", na.strings = "", dec = ".") ## grooming
chi3<- data.frame(chi3[,-1], row.names=chi3[,1])
as.matrix(chi3)
chisq.test(chi3)
res3 <- chisq.test(chi3)
res3
res3[["stdres"]]


##############################
####   COMPARAÇÃO DUAS AMOSTRAS  #####

T21 <- read.csv("T Test.csv", sep = ";", na.strings = "", dec = ".")
T21<- as.data.table(T21) # make your Ground data.frame also a data.table

T21$cond<-as.factor(T21$cond)


#estatistica descritiva
summary(T21)
describeBy(T21$palavras, group = T21$cond)


#teste normalidade 
shapiro.test(T21$palavras)

qqnorm(T21$palavras)
qqline(T21$palavras)

descdist(T21$palavras, discrete = F, boot=500) 

Ord_plot(T21$palavras)

## teste homocedasticidade
bartlett.test(T21$palavras~T21$cond)
leveneTest(T21$palavras~T21$cond)
var.test(T21$palavras~T21$cond) 


#######################
t.test(T21$palavras,mu=5) # Ho: mu=5 (para comparar amostra com pop)

t.test(T21$palavras~T21$cond, paired=TRUE) ## amostras pareadas

t.test(T21$palavras~T21$cond, var.equal=TRUE)

boxplot(T21$palavras~T21$cond) ### para continua x categorica

T2<-aov(T21$palavras~T21$cond)
summary(T2)


####################
####### ANOVA ######


AOV.22 <- read.csv("Anova.22 prego.csv", sep = ";", na.strings = "", dec = ".")
AOV.22<- as.data.table(AOV.22) # make your Ground data.frame also a data.table

AOV.22$Faixa.et<-as.factor(AOV.22$Faixa.et)

summary(AOV.22)


describeBy(AOV.22$Comprim, group = AOV.22$Faixa.et)

shapiro.test(AOV.22$Comprim)
shapiro.test((AOV.22$Comprim[AOV.22$Faixa.et=="1"]))
shapiro.test((AOV.22$Comprim[AOV.22$Faixa.et=="2"]))
shapiro.test((AOV.22$Comprim[AOV.22$Faixa.et=="3"]))
shapiro.test((AOV.22$Comprim[AOV.22$Faixa.et=="4"]))

bartlett.test(AOV.22$Comprim~AOV.22$Faixa.et)
leveneTest(AOV.22$Comprim~AOV.22$Faixa.et)


anova<-aov(AOV.22$Comprim ~ AOV.22$Faixa.et)
summary(anova)

TukeyHSD(aov(anova), ordered = FALSE)
TukeyHSD(aov(anova), ordered = TRUE)

boxplot(AOV.22$Comprim~AOV.22$Faixa.et) ### para continua x categorica


##### Mann-whitney-wilcoxon####

boots21 <- read.csv("boots21.csv", sep = ";", na.strings = "", dec = ".")
boots21<- as.data.table(boots21) # make your Ground data.frame also a data.table
boots21$area<-as.factor(boots21$area)
summary(boots21)
describeBy(boots21$freq.min, group = boots21$area)

Ord_plot(boots21$freq.min)
descdist(boots21$freq.min, discrete = F, boot=500) 
shapiro.test(boots21$freq.min)
qqnorm(boots21$freq.min)
qqline(boots21$freq.min)

MW <- wilcox.test(boots21$freq.min~boots21$area)
MW

Wilk <- wilcox.test(boots21$freq.min~boots21$area, paired = TRUE)
Wilk

kruskal.test(Faixa.et ~ Comprim, data = AOV.22) 


### + post hocs nao paramétricos###


##########################
#### modelos lineares#####


corr.22 <- read.csv("corr_2022.csv", sep = ";", na.strings = "", dec = ",")
corr.22<- as.data.table(corr.22) 

shapiro.test(corr.22$forrageio)
shapiro.test(corr.22$agoda)

plot(forrageio ~ agoda, data = corr.22) ### para duas continuas

corr <-lm (forrageio ~ agoda, data = corr.22, na.action = "na.fail")
summary(corr)

corr[["fitted.values"]]

plot(forrageio ~ agoda, data = corr.22) ### para duas continuas


#############
reg.22 <- read.csv("reg_22.csv", sep = ";", na.strings = "", dec = ".")
reg.22<- as.data.table(reg.22) 

shapiro.test(reg.22$peso.pai)
shapiro.test(reg.22$peso.filho)

reg <-lm (peso.filho ~ peso.pai, data = reg.22, na.action = "na.fail")
summary(reg)

reg[["fitted.values"]]

plot(peso.filho ~ peso.pai, data = reg.22) ### para duas continuas


ggplot(data=reg.22,aes(y=peso.filho,x=peso.pai))+
	geom_point() +
	geom_smooth(method="lm", formula = y~x, colour = "purple")



reg.25 <- read.csv("adoles.csv", sep = ";", na.strings = "", dec = ".")
reg.25<- as.data.table(reg.25) 
shapiro.test(reg.25$peso)
shapiro.test(reg.25$altura)

reg <-lm (peso ~ altura, data = reg.25, na.action = "na.fail")
summary(reg)

reg[["fitted.values"]]

plot(peso ~ altura, data = reg.25) ### para duas continuas


ggplot(data=reg.25,aes(y=peso,x=altura))+
  geom_point() +
  geom_smooth(method="lm", formula = y~x, colour = "purple")







### modelo linear com 3+ variáveis ####

### exemplo notas
mreg22 <- read.csv("mult-reg2.csv", sep = ";", na.strings = "", dec = ".")
mreg22<- as.data.table(mreg22) 

mreg22$turno<-as.factor(mreg22$turno)
mreg22$sexo<-as.factor(mreg22$sexo)

summary(mreg22)

shapiro.test(mreg22$pontos)
qqnorm(mreg22$pontos)
descdist(mreg22$pontos, discrete = F, boot=500) 


### correlacao parcial####

corr <- lm (pontos ~ nota_por, data = mreg22, na.action = "na.fail", )
summary(corr)

corr2 <- lm (pontos ~ nota_mat, data = mreg22, na.action = "na.fail", )
summary(corr2)

corr3 <- lm (nota_por ~ nota_mat, data = mreg22, na.action = "na.fail", )
summary(corr3)

corpar <- lmer (pontos ~ nota_por + (1|nota_mat), data = mreg22, na.action = "na.fail", )
summary(corpar)


### regressao multipla#### 
Modelo1 <- lm (pontos ~ sexo + turno + sexo*turno, data = mreg22, na.action = "na.omit")
summary(Modelo1) ### outra forma de fazer ANOVA two way###

Model2 <- lm (pontos ~ nota_por + nota_mat + nota_hum, data = mreg22, na.action = "na.fail", )
summary(Model2)


vif(Model2)
Model2.res = resid(Model2)
mreg22$M2res <- Model2.res
shapiro.test(mreg22$M2res)
qqnorm(mreg22$M2res)

Model3 <- lm (pontos ~ nota_por + nota_mat + nota_red + nota_ing + nota_hum, data = mreg22, na.action = "na.fail", )
summary(Model3)
CIModel3 <-confint(Model3, method = "boot", nsim = 1000, boot.type = "perc")
CIModel3

vif(Model3)


### mixed model###
Model3 <- lm (pontos ~ nota_por + turno, data = mreg22, na.action = "na.fail")
summary(Model3)
vif(Model3)
Model3.res = resid(Model3)
mreg22$M3res <- Model3.res
shapiro.test(mreg22$M3res)
qqnorm(mreg22$M3res)
CIModel3 <-confint(Model3, method = "boot", nsim = 1000, boot.type = "perc")
CIModel3

Model4 <- lm (pontos ~ nota_por + turno + nota_por*turno, data = mreg22, na.action = "na.fail", )
summary(Model4)
vif(Model4)
Model4.res = resid(Model4)
mreg22$M4res <- Model4.res
shapiro.test(mreg22$M4res)
qqnorm(mreg22$M4res)
CIModel4 <-confint(Model4, method = "boot", nsim = 1000, boot.type = "perc")
CIModel4


Model5 <- lm (pontos ~ nota_por + nota_red + nota_ing + nota_mat+ turno, data = mreg22, na.action = "na.fail", )
summary(Model5)
vif(Model5)
Model5.res = resid(Model5)
mreg22$M5res <- Model5.res
shapiro.test(mreg22$M5res)
qqnorm(mreg22$M5res)
CIModel5 <-confint(Model5, method = "boot", nsim = 1000, boot.type = "perc")
CIModel5


Model6 <- lmer (pontos ~ nota_por + turno + (1|nota_mat), data = mreg22, na.action = "na.fail", )
summary(Model6)
vif(Model6)
Model6.res = resid(Model6)
mreg22$M6res <- Model6.res
shapiro.test(mreg22$M6res)
qqnorm(mreg22$M6res)
CIModel6 <-confint(Model6, method = "boot", nsim = 1000, boot.type = "perc")
CIModel6


############################

### plot separando por var categorica####
ggplot(data=mreg22,aes(y=pontos,x=nota_mat, shape = turno))+
	geom_point(aes(colour=turno), size=2) +
	geom_smooth(method="lm", formula = y~x, colour = "purple")

