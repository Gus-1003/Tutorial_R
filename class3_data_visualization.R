############################################################
############ AULA 3 - Data Visualization ###################
############################################################


############################################################
################ 1. INSTALANDO PACOTES #####################
############################################################

# Instale apenas uma vez

install.packages("ggplot2")
install.packages("psych")


############################################################
################ 2. ATIVANDO PACOTES #######################
############################################################

# Ativa os pacotes da sessão atual

library(ggplot2)
library(psych)


############################################################
################ 3. DEFININDO DIRETÓRIO ####################
############################################################

# Define a pasta onde estão os arquivos

setwd("C:/Users/ariog/Downloads/r_pratica/dados")


############################################################
################ 4. EXTRAÇÃO DOS DADOS #####################
############################################################

# read.csv() importa um arquivo CSV

# sep = ";"
# indica que as colunas são separadas por ;

# dec = ","
# indica que casas decimais usam vírgula

# na.strings = ""
# células vazias serão interpretadas como NA

class_df <- read.csv("class_df_modified.csv",
                     sep = ",",
                     na.strings = "",
                     dec = ".")

class_df
############################################################
################ 5. HISTOGRAMA ############################
############################################################

# Distribuição das médias

hist(class_df$media,
     main = "Distribuição das médias",
     xlab = "Média",
     col = "lightblue")


############################################################
################ 6. BOXPLOT ################################
############################################################

# Comparação das médias por turno

boxplot(class_df$media ~ class_df$turno,
        main = "Média por turno",
        xlab = "Turno",
        ylab = "Média",
        col = "orange")


############################################################
################ 7. SCATTERPLOT ###########################
############################################################

# Relação entre prova1 e média

plot(class_df$prova1,
     class_df$media,
     main = "Prova 1 x Média",
     xlab = "Nota da prova 1",
     ylab = "Média",
     pch = 16,
     col = "blue")


############################################################
################ 8. USANDO GGPLOT2 ########################
############################################################

ggplot(class_df,
       aes(x = media,
           fill = turno)) +
  
  geom_histogram(binwidth = 1) +
  
  labs(title = "Distribuição das médias",
       x = "Média",
       y = "Frequência")