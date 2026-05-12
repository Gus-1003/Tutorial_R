############################################################
###################### AULA 2 - ETL ########################
######## EXTRACT, TRANSFORM AND LOAD COM DATASETS ##########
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

class_df <- read.csv("data_of_class.csv",
                     sep = ";",
                     na.strings = "",
                     dec = ",")


############################################################
################ 5. VISUALIZAÇÃO INICIAL ###################
############################################################

# Mostra as 6 primeiras linhas

head(class_df)

# Mostra as 6 últimas linhas

tail(class_df)

# Abre planilha em aba adjacente

View(class_df)


############################################################
############### 6. ESTRUTURA DO DATASET ####################
############################################################

# str() mostra:
# tipos das variáveis
# quantidade de linhas
# quantidade de colunas
# exemplos dos dados

str(class_df)

# Mostra o tipo de uma coluna específica

class(class_df$turno)

class(class_df$media)


############################################################
################ 7. ESTATÍSTICA DESCRITIVA #################
############################################################

# Estatísticas básicas do dataset

summary(class_df)

# Estatísticas mais detalhadas
# para variáveis numéricas

describe(class_df)


############################################################
############### 8. ACESSANDO COLUNAS #######################
############################################################

# Selecionando apenas a coluna media

class_df$media

# Selecionando apenas a coluna turno

class_df$turno


############################################################
################ 9. FILTRANDO DADOS ########################
############################################################

# Filtrar alunos do turno Vespertino

class_df[class_df$turno == "Vespertino", ]


############################################################
######## FILTRANDO COM MAIS DE UMA CONDIÇÃO ################
############################################################

# Alunos do Vespertino com média maior que 7

class_df[class_df$turno == "Vespertino" &
           class_df$media > 7, ]


############################################################
############## FILTRANDO COM OPERADOR OU ###################
############################################################

# Alunos do Matutino OU Noturno

class_df[class_df$sexo == "masculino" |
           class_df$turno == "Noturno", ]


############################################################
############### 10. SELECIONANDO COLUNAS ###################
############################################################

# Seleciona apenas:
# id_aluno
# media
# turno

sub_class = class_df[, c("sexo",
             "media",
             "turno")]

View(sub_class)


############################################################
############### 11. CRIANDO NOVAS COLUNAS ##################
############################################################

# Criando coluna de situação do aluno

class_df$situacao <- "Reprovado"
class_df

# Alterando para aprovado
# quando média >= 7

class_df$situacao[class_df$media >= 7] <- "Aprovado"
class_df


############################################################
############### 12. ALTERANDO VALORES ######################
############################################################

# Exemplo:
# adicionar 1 ponto em todas as médias

class_df$media <- class_df$media + 1
class_df


############################################################
############### LIMITANDO VALORES ##########################
############################################################

class_df$media[class_df$media < 5] <- 0
class_df


############################################################
################ 13. ORDENAÇÃO DOS DADOS ###################
############################################################

# Ordenar por média crescente

class_df[order(class_df$media), ]

# Ordenar por média decrescente

class_df[order(-class_df$media), ]


############################################################
################ 14. REMOVENDO COLUNAS #####################
############################################################

# Remove coluna chamada prova4

# class_df$prova4 <- NULL


############################################################
################ 15. REMOVENDO LINHAS ######################
############################################################

# Remove alunos com média NA

class_df <- class_df[!is.na(class_df$media), ]


############################################################
################ 16. CONTAGEM DE CATEGORIAS ################
############################################################

# Frequência absoluta

table(class_df$turno)

# Frequência relativa (%)

prop.table(table(class_df$turno))


############################################################
################ 17. EXPORTANDO DADOS ######################
############################################################

# Salva dataset modificado

write.csv(class_df,
          "class_df_modified.csv",
          row.names = FALSE)