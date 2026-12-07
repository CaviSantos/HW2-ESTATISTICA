saidas:

codigo 1:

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

codigo 2:

codigo 3:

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
Warning message:
In hist.default(T_box, breaks = breaks_comuns, probability = TRUE,  :
  argument 'probability' is not made use of
Warning message:
In hist.default(T_r, breaks = breaks_comuns, probability = TRUE,  :
  argument 'probability' is not made use of

SIMULACAO CONCLUIDA
Numero de temperaturas por metodo: 850 
Temperatura critica: 62.14726

