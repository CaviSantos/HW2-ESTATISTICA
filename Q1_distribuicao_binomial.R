# 1. Parametros da distribuicao


# Maior matricula da equipe: 565324
M <- 565324

# Probabilidade de processamento adicional
p <- 0.05 + (M %% 100) / 200

# Numero de requisicoes
n <- 50

# Valores possiveis de X
x <- 0:n

cat("Probabilidade teorica:", p, "\n")
cat("Numero de requisicoes:", n, "\n\n")


# 2. PMF e CDF

# Funcao de massa de probabilidade
pmf <- dbinom(x, size = n, prob = p)

# Funcao de distribuicao acumulada
cdf <- pbinom(x, size = n, prob = p)

# Graficos lado a lado
par(mfrow = c(1, 2))

# Grafico da PMF
plot(x, pmf,
     type = "h",
     main = "Distribuicao Binomial - PMF",
     xlab = "Numero de requisicoes (X)",
     ylab = "P(X = x)",
     col = "blue",
     lwd = 2)

# Grafico da CDF
plot(x, cdf,
     type = "s",
     main = "Distribuicao Binomial - CDF",
     xlab = "Numero de requisicoes (X)",
     ylab = "P(X <= x)",
     col = "red",
     lwd = 2)

# Restaurar configuracao grafica
par(mfrow = c(1, 1))


# 3. Valor esperado, variancia e desvio padrao

# Valor esperado
esperanca <- n * p

# Variancia
variancia <- n * p * (1 - p)

# Desvio padrao
desvio_padrao <- sqrt(variancia)

cat("PROPRIEDADES DA DISTRIBUICAO\n")
cat("Valor esperado:", esperanca, "\n")
cat("Variancia:", variancia, "\n")
cat("Desvio padrao:", desvio_padrao, "\n\n")


# 4. Calculo das probabilidades

# (a) P(X >= 20)
prob_a <- pbinom(19, size = n, prob = p,
                 lower.tail = FALSE)

# (b) P(30 < X < 43)
prob_b <- sum(dbinom(31:42, size = n, prob = p))

# (c) P(X = 31)
prob_c <- dbinom(31, size = n, prob = p)

cat("PROBABILIDADES\n")
cat("P(X >= 20):",
    format(prob_a, scientific = TRUE), "\n")

cat("P(30 < X < 43):",
    format(prob_b, scientific = TRUE), "\n")

cat("P(X = 31):",
    format(prob_c, scientific = TRUE), "\n\n")


# 5. Estimacao por maxima verossimilhanca (MLE)


# Fixando a semente aleatoria
set.seed(123)

# Gerando 50 observacoes independentes de Bernoulli
amostra <- rbinom(n, size = 1, prob = p)

# Quantidade de sucessos observados
k <- sum(amostra)

# Estimador de maxima verossimilhanca
p_hat <- k / n

# Diferenca entre a estimativa e o valor teorico
diferenca <- p_hat - p

cat("ESTIMACAO POR MAXIMA VEROSSIMILHANCA\n")
cat("Quantidade de sucessos:", k, "\n")
cat("Probabilidade teorica:", p, "\n")
cat("Probabilidade estimada (MLE):", p_hat, "\n")
cat("Diferenca:", diferenca, "\n")
