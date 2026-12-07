# 1. Geracao de 100 observacoes emparelhadas de X e T

# Parametros das distribuicoes
n <- 100

# Distribuicao Binomial de X (Questao 1)
p <- 0.17
n_binomial <- 50

# Distribuicao Normal de T (Questao 3)
mu <- 62
sigma <- 3.5

# Fixando a semente aleatoria
set.seed(123)

# Gerando 100 observacoes de X
X <- rbinom(n, size = n_binomial, prob = p)

# Gerando 100 observacoes de T
T <- rnorm(n, mean = mu, sd = sigma)

# Organizando as observacoes emparelhadas
dados <- data.frame(X = X, T = T)

# Exibindo as primeiras observacoes
cat("PRIMEIRAS OBSERVACOES\n")
print(head(dados))

# Verificando as dimensoes
cat("\nDimensoes do conjunto de dados:\n")
print(dim(dados))


# 2. Grafico de dispersao e correlacao de Pearson

# Grafico de dispersao
plot(dados$X, dados$T,
     main = "Temperatura da CPU em funcao de X",
     xlab = "Numero de requisicoes com processamento adicional (X)",
     ylab = "Temperatura da CPU (graus Celsius)",
     pch = 19,
     col = "steelblue")

# Coeficiente de correlacao de Pearson
correlacao <- cor(dados$X, dados$T,
                  method = "pearson")

cat("\nCORRELACAO DE PEARSON\n")
cat("Coeficiente de correlacao:", correlacao, "\n")

# Teste de correlacao
teste_cor <- cor.test(dados$X, dados$T,
                      method = "pearson")

cat("\nTESTE DE CORRELACAO\n")
print(teste_cor)


# 3. Regressao linear simples pelo metodo OLS

# Ajustando a regressao linear simples
modelo <- lm(T ~ X, data = dados)

# Resumo do modelo
cat("\nRESUMO DA REGRESSAO LINEAR\n")
print(summary(modelo))

# Obtendo os coeficientes
coeficientes <- coef(modelo)

beta_0 <- unname(coeficientes[1])
beta_1 <- unname(coeficientes[2])

# Exibindo a equacao estimada
cat("\nCOEFICIENTES DA REGRESSAO\n")
cat("Intercepto:", beta_0, "\n")
cat("Coeficiente angular:", beta_1, "\n")

cat("Equacao estimada:\n")
cat("T =", beta_0, "+", beta_1, "* X\n")

# Grafico de dispersao com reta ajustada
plot(dados$X, dados$T,
     main = "Regressao Linear: Temperatura em funcao de X",
     xlab = "Numero de requisicoes (X)",
     ylab = "Temperatura da CPU (graus Celsius)",
     pch = 19,
     col = "steelblue")

# Adicionando a reta de regressao
abline(modelo, col = "red", lwd = 2)

# Legenda
legend("topleft",
       legend = c("Observacoes", "Reta ajustada"),
       col = c("steelblue", "red"),
       pch = c(19, NA),
       lty = c(NA, 1),
       bty = "n")


# 4. Coeficiente de determinacao e analise dos residuos

# Coeficiente de determinacao
R2 <- summary(modelo)$r.squared

cat("\nCOEFICIENTE DE DETERMINACAO\n")
cat("R2:", R2, "\n")

# Recuperando os residuos
residuos <- residuals(modelo)

# Recuperando os valores ajustados
valores_ajustados <- fitted(modelo)

# Graficos padrao de diagnostico da regressao
par(mfrow = c(2, 2))

plot(modelo)

# Restaurando configuracao grafica
par(mfrow = c(1, 1))


# 5. Analise complementar dos residuos

# Histograma dos residuos
hist(residuos,
     main = "Distribuicao dos Residuos",
     xlab = "Residuos",
     ylab = "Frequencia",
     col = "lightblue",
     border = "white")

# Residuos em funcao de X
plot(dados$X, residuos,
     main = "Residuos em funcao de X",
     xlab = "Numero de requisicoes (X)",
     ylab = "Residuos",
     pch = 19,
     col = "steelblue")

abline(h = 0, col = "red", lwd = 2, lty = 2)


# 6. Resumo dos resultados

cat("\nRESUMO FINAL\n")

cat("Correlacao de Pearson:", correlacao, "\n")
cat("Intercepto:", beta_0, "\n")
cat("Coeficiente angular:", beta_1, "\n")
cat("Coeficiente de determinacao R2:", R2, "\n")

cat("\nResumo dos residuos:\n")
print(summary(residuos))

cat("\nMedia dos residuos:",
    mean(residuos), "\n")

cat("\nSIMULACAO CONCLUIDA\n")
