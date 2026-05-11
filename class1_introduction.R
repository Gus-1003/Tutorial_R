############################################################
#################### AULA 1 - INTRODUÇÃO AO R ##############
############################################################


##############################
#### 1. CRIANDO OBJETOS ######
##############################

# O operador <- significa:
# "guarde esse valor dentro do objeto"

x <- 10
y <- 5

# Visualizando os objetos

x
y


####################################
#### 2. OPERAÇÕES ARITMÉTICAS ######
####################################

# Soma

x + y

# Subtração

x - y

# Multiplicação

x * y

# Divisão

x / y

# Potência

x^2

# Raiz quadrada

sqrt(x)

# Logaritmo natural

log(x)


#########################################
#### 3. EXPRESSÕES MATEMÁTICAS ##########
#########################################

# O R respeita prioridade matemática

2 + 3 * 4

# Usando parênteses

(2 + 3) * 4

# Expressão mais complexa

((10 + 2) * 5) / 2


###################################
#### 4. TIPOS DE VARIÁVEIS ########
###################################

# Variável numérica

idade <- 25

# Variável texto
# Textos precisam de aspas

nome <- "Ana"

# Variável lógica

aprovado <- TRUE

# Visualizando variáveis

idade
nome
aprovado


########################################
#### 5. DESCOBRINDO O TIPO ###########
########################################

# class() mostra o tipo da variável

class(idade)

class(nome)

class(aprovado)


##################################
#### 6. COMANDO PRINT() ##########
##################################

# print() mostra explicitamente o resultado

print(x)

print(nome)

# Misturando texto e variável

print(paste("O valor de x é", x))


###########################
#### 7. VETORES ###########
###########################

# c() significa "combine"

notas <- c(7, 8, 5, 9, 10)

# Visualizando o vetor

notas


#######################################
#### 8. FUNÇÕES BÁSICAS EM VETORES ####
#######################################

# Média

mean(notas)

# Soma

sum(notas)

# Tamanho do vetor

length(notas)

# Maior valor

max(notas)

# Menor valor

min(notas)

# Desvio padrão

sd(notas)


#########################################
#### 9. OPERAÇÕES COM VETORES ###########
#########################################

# Somando 1 em todos os elementos

notas + 1

# Multiplicando todos por 2

notas * 2

# Elevando ao quadrado

notas^2


############################################
#### 10. SELECIONANDO ELEMENTOS ###########
############################################

# IMPORTANTE:
# No R os índices começam em 1

# Primeiro elemento

notas[1]

# Terceiro elemento

notas[3]

# Vários elementos

notas[c(1,3,5)]


####################################
#### 11. SEQUÊNCIAS NUMÉRICAS ######
####################################

# Sequência de 1 até 10

1:10

# Sequência com intervalo

seq(from = 0,
    to = 10,
    by = 2)


##################################
#### 12. COMANDO PLOT() ##########
##################################

# Gráfico simples

plot(notas)

# Gráfico de linhas

plot(notas,
     type = "l")

# Gráfico de pontos

plot(notas,
     type = "p")

# Linhas e pontos

plot(notas,
     type = "b")


###########################################
#### 13. PERSONALIZANDO GRÁFICOS ##########
###########################################
# type = tipo do gráfico
#
# "p" = pontos
# "l" = linhas
# "b" = pontos + linhas
# "o" = linhas sobre os pontos
# "h" = linhas verticais
# "s" = gráfico em degraus
# "n" = não desenha os dados


# main = título principal do gráfico


# xlab = nome do eixo X


# ylab = nome do eixo Y


# col = cor dos elementos do gráfico
#
# cores comuns:
# "red"
# "blue"
# "green"
# "black"
# "purple"
# "orange"
# "pink"
# "gray"


# pch = formato dos pontos
#
# pch = 1   -> círculo vazio
# pch = 16  -> círculo preenchido
# pch = 17  -> triângulo
# pch = 15  -> quadrado
# pch = 18  -> losango


# lwd = espessura da linha
#
# valores maiores deixam a linha mais grossa
# exemplo:
# lwd = 1
# lwd = 2
# lwd = 4


# cex = tamanho dos pontos/textos
#
# exemplo:
# cex = 1
# cex = 1.5
# cex = 2


# xlim = limite do eixo X
#
# exemplo:
# xlim = c(0,10)


# ylim = limite do eixo Y
#
# exemplo:
# ylim = c(0,100)


# las = orientação dos números dos eixos
#
# las = 0 -> padrão
# las = 1 -> horizontal
# las = 2 -> perpendicular
# las = 3 -> vertical

plot(notas,
     type = "b",
     main = "Notas dos alunos",
     xlab = "Aluno",
     ylab = "Nota",
     pch = 17,
     lwd = 2)


##################################################
#### 14. GRÁFICOS DE FUNÇÕES MATEMÁTICAS #########
##################################################

# Criando sequência de valores

x <- seq(-2, 2, by = 0.1)


#############################
#### FUNÇÃO LINEAR ##########
#############################

# y = 2x + 1

y <- 2*x + 1

plot(x,
     y,
     type = "l",
     main = "Função Linear",
     xlab = "x",
     ylab = "y")


#################################
#### FUNÇÃO QUADRÁTICA ##########
#################################

# y = x²

y <- x^2+1

plot(x,
     y,
     type = "l",
     main = "Função Quadrática",
     xlab = "x",
     ylab = "y")


###########################
#### FUNÇÃO SENO ##########
###########################

# y = sen(x)

y <- sin(x)

plot(x,
     y,
     type = "l",
     main = "Função Seno",
     xlab = "x",
     ylab = "y")