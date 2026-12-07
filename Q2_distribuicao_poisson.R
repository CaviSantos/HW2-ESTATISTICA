
# 1. Calculo dos parametros


# Resultados da Questao 1
m <- 8.5
c_valor <- sqrt(7.055)

# Numero de requisicoes por dia
N <- round(m * 10^6)

# Probabilidade de alerta por requisicao
p_alerta <- c_valor / N

# Parametro da distribuicao de Poisson
lambda <- N * p_alerta

cat("PARAMETROS DA DISTRIBUICAO\n")
cat("Requisicoes por dia:", N, "\n")
cat("Probabilidade de alerta:", p_alerta, "\n")
cat("Parametro lambda:", lambda, "\n\n")


# 2. Esperanca e variancia

# Distribuicao Binomial exata
media_binomial <- N * p_alerta

variancia_binomial <- N * p_alerta * (1 - p_alerta)

# Distribuicao de Poisson
media_poisson <- lambda

variancia_poisson <- lambda

# Comparacao dos resultados
comparacao <- data.frame(
  Propriedade = c("Esperanca", "Variancia"),
  Binomial = c(media_binomial, variancia_binomial),
  Poisson = c(media_poisson, variancia_poisson)
)

cat("COMPARACAO DAS DISTRIBUICOES\n")
print(comparacao, row.names = FALSE)

cat("\nDiferenca entre as variancias:",
    abs(variancia_binomial - variancia_poisson), "\n\n")


# 3. Simulacao de 10.000 dias pela Binomial exata

# Quantidade de dias simulados
n_dias <- 10000

# Fixando a semente aleatoria
set.seed(123)

# Gerando os alertas diarios pela Binomial exata
Y_sim <- rbinom(n_dias, size = N, prob = p_alerta)

# Valores de alertas considerados no grafico
y_max <- max(max(Y_sim), qpois(0.999, lambda))

valores <- 0:y_max

# Frequencias relativas observadas
freq_rel <- tabulate(
  Y_sim + 1,
  nbins = y_max + 1
) / n_dias

# PMF da distribuicao de Poisson
pmf_poisson <- dpois(valores, lambda = lambda)


# 4. Grafico comparativo Binomial x Poisson

plot(valores, freq_rel,
     type = "h",
     lwd = 3,
     col = "steelblue",
     ylim = c(0, max(freq_rel, pmf_poisson) * 1.1),
     main = "Comparacao: Binomial e Poisson",
     xlab = "Numero diario de alertas (Y)",
     ylab = "Frequencia relativa / Probabilidade")

# Adicionando a PMF de Poisson
points(valores, pmf_poisson,
       type = "b",
       col = "red",
       pch = 19,
       lwd = 2)

# Legenda
legend("topright",
       legend = c("Frequencia relativa simulada",
                  "PMF de Poisson"),
       col = c("steelblue", "red"),
       lty = 1,
       pch = c(NA, 19),
       bty = "n")


# 5. Estatisticas da simulacao

media_simulada <- mean(Y_sim)
variancia_simulada <- var(Y_sim)

cat("\nRESULTADOS DA SIMULACAO\n")
cat("Dias simulados:", n_dias, "\n")
cat("Media simulada:", media_simulada, "\n")
cat("Variancia simulada:", variancia_simulada, "\n")

cat("\nCOMPARACAO COM OS VALORES TEORICOS\n")
cat("Media teorica:", media_binomial, "\n")
cat("Variancia teorica:", variancia_binomial, "\n")
