
# 1. Funcao para geracao de valores pela transformacao
#    de Box-Muller

box_muller <- function(n) {

  # Quantidade de pares necessarios
  n_pares <- ceiling(n / 2)

  # Geracao de duas variaveis uniformes independentes
  U1 <- runif(n_pares)
  U2 <- runif(n_pares)

  # Evita o logaritmo de zero
  U1 <- pmax(U1, .Machine$double.xmin)

  # Transformacao de Box-Muller
  Z1 <- sqrt(-2 * log(U1)) * cos(2 * pi * U2)
  Z2 <- sqrt(-2 * log(U1)) * sin(2 * pi * U2)

  # Organizacao dos valores em um unico vetor
  Z <- as.vector(rbind(Z1, Z2))

  # Retornando somente a quantidade necessaria
  return(Z[seq_len(n)])
}


# 2. Parametros e geracao das temperaturas

# Valor esperado obtido na Questao 1
m <- 8.5

# Numero de temperaturas
nT <- round(100 * m)

# Parametros da distribuicao Normal
mu <- 62
sigma <- 3.5

# Fixando a semente aleatoria uma unica vez
set.seed(123)

# Primeiro conjunto: transformacao de Box-Muller
Z_box <- box_muller(nT)
T_box <- mu + sigma * Z_box

# Segundo conjunto: gerador normal nativo do R
T_r <- rnorm(nT, mean = mu, sd = sigma)

# Verificando a quantidade de observacoes
cat("Quantidade de temperaturas Box-Muller:",
    length(T_box), "\n")

cat("Quantidade de temperaturas rnorm:",
    length(T_r), "\n\n")


# 3. Temperatura critica e probabilidades

# Parametros da distribuicao Binomial da Questao 1
n <- 50
p <- 0.17

# Calculando r = P(X >= E[X])
# Como E[X] = 8.5 e X e discreta, temos P(X >= 9)
r <- pbinom(8, size = n, prob = p,
            lower.tail = FALSE)

# Calculando a temperatura critica
Tcrit <- qnorm(1 - r, mean = mu, sd = sigma)

cat("PROBABILIDADE DE REFERENCIA E TEMPERATURA CRITICA\n")
cat("Probabilidade r:", r, "\n")
cat("Temperatura critica:", Tcrit, "graus Celsius\n\n")


# 4. Estatisticas descritivas dos dois conjuntos

estatisticas <- data.frame(
  Metodo = c("Box-Muller", "rnorm"),
  Media = c(mean(T_box), mean(T_r)),
  Desvio_padrao = c(sd(T_box), sd(T_r)),
  Minimo = c(min(T_box), min(T_r)),
  Maximo = c(max(T_box), max(T_r))
)

cat("ESTATISTICAS DESCRITIVAS\n")
print(estatisticas, row.names = FALSE)


# 5. Probabilidades teoricas

# P(T > 68)
prob_68 <- pnorm(68, mean = mu, sd = sigma,
                 lower.tail = FALSE)

# P(60 < T < 65)
prob_intervalo <- pnorm(65, mean = mu, sd = sigma) -
                  pnorm(60, mean = mu, sd = sigma)

cat("\nPROBABILIDADES TEORICAS\n")
cat("P(T > 68):", prob_68, "\n")
cat("P(60 < T < 65):", prob_intervalo, "\n")
cat("P(T > Tcrit):", r, "\n")


# 6. Probabilidades empiricas e comparacao

probabilidades <- data.frame(

  Evento = c(
    "P(T > 68)",
    "P(60 < T < 65)",
    "P(T > Tcrit)"
  ),

  Teorica = c(
    prob_68,
    prob_intervalo,
    r
  ),

  Box_Muller = c(
    mean(T_box > 68),
    mean(T_box > 60 & T_box < 65),
    mean(T_box > Tcrit)
  ),

  rnorm = c(
    mean(T_r > 68),
    mean(T_r > 60 & T_r < 65),
    mean(T_r > Tcrit)
  )
)

cat("\nCOMPARACAO DAS PROBABILIDADES\n")
print(probabilidades, row.names = FALSE)



# 7. Histogramas com densidade Normal teorica

# Unindo os dois conjuntos de temperaturas
temperaturas <- c(T_box, T_r)

# Definindo intervalos comuns para os histogramas
breaks_comuns <- pretty(range(temperaturas), n = 20)

# Calculando as densidades dos histogramas
hist_box <- hist(
  T_box,
  breaks = breaks_comuns,
  probability = TRUE,
  plot = FALSE
)

hist_r <- hist(
  T_r,
  breaks = breaks_comuns,
  probability = TRUE,
  plot = FALSE
)

# Limite vertical comum aos dois graficos
ymax <- 1.1 * max(
  hist_box$density,
  hist_r$density,
  dnorm(mu, mean = mu, sd = sigma)
)

# Graficos lado a lado
par(mfrow = c(1, 2))

# Histograma Box-Muller
hist(T_box,
     breaks = breaks_comuns,
     probability = TRUE,
     main = "Temperaturas - Box-Muller",
     xlab = "Temperatura da CPU (graus Celsius)",
     ylab = "Densidade",
     col = "lightblue",
     border = "white",
     ylim = c(0, ymax))

# Densidade Normal teorica
curve(dnorm(x, mean = mu, sd = sigma),
      from = min(breaks_comuns),
      to = max(breaks_comuns),
      add = TRUE,
      col = "red",
      lwd = 2)

legend("topright",
       legend = "Densidade Normal teorica",
       col = "red",
       lwd = 2,
       bty = "n")


# Histograma utilizando rnorm
hist(T_r,
     breaks = breaks_comuns,
     probability = TRUE,
     main = "Temperaturas - rnorm",
     xlab = "Temperatura da CPU (graus Celsius)",
     ylab = "Densidade",
     col = "lightgreen",
     border = "white",
     ylim = c(0, ymax))

# Densidade Normal teorica
curve(dnorm(x, mean = mu, sd = sigma),
      from = min(breaks_comuns),
      to = max(breaks_comuns),
      add = TRUE,
      col = "red",
      lwd = 2)

legend("topright",
       legend = "Densidade Normal teorica",
       col = "red",
       lwd = 2,
       bty = "n")

# Restaurar configuracao grafica
par(mfrow = c(1, 1))


# 8. Finalizacao

cat("\nSIMULACAO CONCLUIDA\n")
cat("Numero de temperaturas por metodo:", nT, "\n")
cat("Temperatura critica:", Tcrit, "\n")
