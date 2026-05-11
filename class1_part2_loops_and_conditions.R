############################################################
########### 16. CONDICIONAIS (IF E ELSE) ###################
############################################################

# Condicionais permitem tomar decisões no código

# Estrutura básica:
#
# if(condição){
#    código
# }


############################
#### EXEMPLO SIMPLES #######
############################

x <- 10

if(x > 5){
  
  print("x é maior que 5")
  
}


##################################
#### IF + ELSE ###################
##################################

idade <- 16

if(idade >= 18){
  
  print("Maior de idade")
  
} else {
  
  print("Menor de idade")
  
}


#########################################
#### IF + ELSE IF + ELSE ################
#########################################

nota <- 7

if(nota >= 7){
  
  print("Aprovado")
  
} else if(nota >= 5){
  
  print("Recuperação")
  
} else {
  
  print("Reprovado")
  
}


#########################################################
########### OPERADORES LÓGICOS IMPORTANTES ##############
#########################################################

# >   maior que
# <   menor que
# >=  maior ou igual
# <=  menor ou igual
# ==  igual
# !=  diferente

# &   E
# |   OU


####################################
#### EXEMPLO COM OPERADOR E ########
####################################

idade <- 20
tem_documento <- TRUE

if(idade >= 18 & tem_documento == TRUE){
  
  print("Entrada permitida")
  
}


############################################################
################ 17. LAÇOS DE REPETIÇÃO ####################
############################################################

# Laços executam código várias vezes


###########################
#### LOOP FOR #############
###########################

# Estrutura:
#
# for(objeto in sequência){
#    código
# }


##################################
#### EXEMPLO SIMPLES #############
##################################

for(i in 1:5){
  
  print(i)
  
}


#########################################
#### LOOP COM OPERAÇÃO ##################
#########################################

for(i in 1:5){
  
  print(i^2)
  
}


##########################################
#### LOOP COM VETOR ######################
##########################################

notas <- c(7, 8, 5, 9, 10)

for(i in notas){
  
  print(i)
  
}


################################################
#### ACUMULANDO VALORES ########################
################################################

soma <- 0

for(i in 1:10){
  
  soma <- soma + i
  
}

soma


##################################################
################ LOOP WHILE ######################
##################################################

# while executa enquanto a condição for verdadeira


contador <- 1

while(contador <= 5){
  
  print(contador)
  
  contador <- contador + 1
  
}


############################################################
################## 18. CRIANDO FUNÇÕES #####################
############################################################

# Funções servem para reutilizar código


#####################################
#### FUNÇÃO SIMPLES #################
#####################################

somar <- function(a, b){
  
  resultado <- a + b
  
  return(resultado)
  
}


###################################
#### CHAMANDO A FUNÇÃO ############
###################################

somar(2, 3)

somar(10, 5)


##################################################
#### FUNÇÃO COM TEXTO ############################
##################################################

saudacao <- function(nome){
  
  print(paste("Olá", nome))
  
}


saudacao("Ana")

saudacao("Carlos")


#####################################################
#### FUNÇÃO PARA MÉDIA ##############################
#####################################################

media_notas <- function(x){
  
  media <- mean(x)
  
  return(media)
  
}


notas <- c(7, 8, 5, 9, 10)

media_notas(notas)


######################################################
#### FUNÇÃO COM CONDICIONAL ##########################
######################################################

resultado_final <- function(nota){
  
  if(nota >= 7){
    
    print("Aprovado")
    
  } else {
    
    print("Reprovado")
    
  }
  
}


resultado_final(8)

resultado_final(4)


##########################################################
################## EXEMPLOS MAIS VISUAIS #################
##########################################################

# Função para gerar gráfico


grafico_quadratico <- function(){
  
  x <- seq(-10, 10, by = 0.1)
  
  y <- x^2
  
  plot(x,
       y,
       type = "l",
       col = "blue",
       lwd = 3,
       main = "Função Quadrática")
  
}


grafico_quadratico()