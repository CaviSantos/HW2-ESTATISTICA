# Saídas das Execuções

## Questão 1 — Distribuição Binomial

```text
Probabilidade teorica: 0.17
Numero de requisicoes: 50

PROPRIEDADES DA DISTRIBUICAO
Valor esperado: 8.5
Variancia: 7.055
Desvio padrao: 2.656125

PROBABILIDADES
P(X >= 20): 9.995811e-05
P(30 < X < 43): 1.396422e-12
P(X = 31): 1.228454e-12

ESTIMACAO POR MAXIMA VEROSSIMILHANCA
Quantidade de sucessos: 11
Probabilidade teorica: 0.17
Probabilidade estimada (MLE): 0.22
Diferenca: 0.05
```

## Questão 2 — Distribuição de Poisson

```text
PARAMETROS DA DISTRIBUICAO
Requisicoes por dia: 8500000
Probabilidade de alerta: 3.124853e-07
Parametro lambda: 2.656125

COMPARACAO DAS DISTRIBUICOES

 Propriedade  Binomial   Poisson
   Esperanca  2.656125  2.656125
   Variancia  2.656124  2.656125

Diferenca entre as variancias: 8.3e-07

RESULTADOS DA SIMULACAO
Dias simulados: 10000
Media simulada: 2.6377
Variancia simulada: 2.605299

COMPARACAO COM OS VALORES TEORICOS
Media teorica: 2.656125
Variancia teorica: 2.656124
```

## Questão 3 — Distribuição Normal e Box-Muller

```text
Quantidade de temperaturas Box-Muller: 850
Quantidade de temperaturas rnorm: 850

PROBABILIDADE DE REFERENCIA E TEMPERATURA CRITICA
Probabilidade r: 0.48322
Temperatura critica: 62.14726 graus Celsius

ESTATISTICAS DESCRITIVAS

     Metodo    Media Desvio_padrao   Minimo   Maximo
 Box-Muller 61.97135      3.449385 49.61690 71.75431
      rnorm 62.09699      3.519808 52.16579 73.14416

PROBABILIDADES TEORICAS
P(T > 68): 0.04323813
P(60 < T < 65): 0.5204624
P(T > Tcrit): 0.48322

COMPARACAO DAS PROBABILIDADES

         Evento    Teorica Box_Muller      rnorm
      P(T > 68) 0.04323813 0.03647059 0.04705882
 P(60 < T < 65) 0.52046245 0.50823529 0.52235294
   P(T > Tcrit) 0.48321996 0.48705882 0.50470588

SIMULACAO CONCLUIDA
Numero de temperaturas por metodo: 850
Temperatura critica: 62.14726
```

**Avisos apresentados durante a execução:**

```text
Warning message:
In hist.default(T_box, breaks = breaks_comuns, probability = TRUE, :
  argument 'probability' is not made use of

Warning message:
In hist.default(T_r, breaks = breaks_comuns, probability = TRUE, :
  argument 'probability' is not made use of
```

## Questão 4 — Correlação e Regressão Linear

### Primeiras observações

```text
   X        T
1  7 62.88661
2 11 61.90009
3  8 61.84995
4 12 66.79011
5 13 61.20980
6  4 67.30765

Dimensoes do conjunto de dados:
[1] 100   2
```

### Correlação de Pearson

```text
CORRELACAO DE PEARSON
Coeficiente de correlacao: -0.009289781

TESTE DE CORRELACAO

        Pearson's product-moment correlation

data:  dados$X and dados$T
t = -0.091968, df = 98, p-value = 0.9269
alternative hypothesis: true correlation is not equal to 0

95 percent confidence interval:
 -0.2053332  0.1874704

sample estimates:
         cor
-0.009289781
```

### Regressão Linear

```text
RESUMO DA REGRESSAO LINEAR

Call:
lm(formula = T ~ X, data = dados)

Residuals:
    Min      1Q  Median      3Q     Max
-7.8764 -2.1442 -0.0122  2.0520  7.8255

Coefficients:
            Estimate Std. Error t value Pr(>|t|)
(Intercept) 61.91406    1.16164  53.299   <2e-16 ***
X           -0.01198    0.13024  -0.092    0.927

---
Signif. codes:
0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

Residual standard error: 3.394 on 98 degrees of freedom

Multiple R-squared:  8.63e-05
Adjusted R-squared: -0.01012

F-statistic: 0.008458 on 1 and 98 DF, p-value: 0.9269
```

### Coeficientes da Regressão

```text
COEFICIENTES DA REGRESSAO
Intercepto: 61.91406
Coeficiente angular: -0.01197809

Equacao estimada:
T = 61.91406 + -0.01197809 * X
```

### Coeficiente de Determinação

```text
COEFICIENTE DE DETERMINACAO
R2: 8.630003e-05
```

### Resumo Final

```text
RESUMO FINAL

Correlacao de Pearson: -0.009289781
Intercepto: 61.91406
Coeficiente angular: -0.01197809
Coeficiente de determinacao R2: 8.630003e-05

Resumo dos residuos:
    Min.  1st Qu.   Median     Mean  3rd Qu.     Max.
-7.87637 -2.14417 -0.01224  0.00000  2.05200  7.82545

Media dos residuos: -1.41432e-16
```
