# ============================================================================
# ANÁLISE DE HIPÓTESES: HORAS DE IA GENERATIVA E DESEMPENHO ACADÊMICO
# Objetivo: Investigar a relação entre o uso semanal de IA generativa
# e o desempenho acadêmico dos estudantes.
# ============================================================================

# ============================================================================
# ETAPA 0 - CONFIGURAÇÕES INICIAIS
# ============================================================================

# Leitura do arquivo CSV.
dados <- read.csv("arquivo.csv")

# Definição do nível de significância dos testes estatísticos.
alpha <- 0.05

# Definição das variáveis utilizadas na análise.
variaveis <- c(
  "Student_ID",
  "Weekly_GenAI_Hours",
  "Post_Semester_GPA",
  "Pre_Semester_GPA",
  "Traditional_Study_Hours"
)

# ============================================================================
# ETAPA 1 - VERIFICAÇÃO E PREPARAÇÃO DOS DADOS
# ============================================================================

# Verifica se todas as variáveis necessárias estão presentes.
colunas_ausentes <- setdiff(variaveis, names(dados))

if (length(colunas_ausentes) > 0) {
  stop(
    "Colunas ausentes no arquivo CSV: ",
    paste(colunas_ausentes, collapse = ", ")
  )
} else {
  cat("Todas as variáveis necessárias foram encontradas.\n")
}

# Informações gerais do conjunto de dados.
cat("Quantidade de registros:", nrow(dados), "\n")
cat("Quantidade de colunas:", ncol(dados), "\n")

# Verificação de valores ausentes nas variáveis de interesse.
cat("\nValores ausentes por variável:\n")
print(colSums(is.na(dados[variaveis])))

# Verificação de registros duplicados.
cat("\nLinhas completamente duplicadas:",
    sum(duplicated(dados)), "\n")

# Verificação de IDs duplicados.
cat("IDs de estudantes duplicados:",
    sum(duplicated(dados$Student_ID)), "\n")

# Remoção de registros com valores ausentes nas variáveis utilizadas.
d <- dados[complete.cases(dados[variaveis]), ]

# Extração das variáveis principais da análise.
x <- d$Weekly_GenAI_Hours
y <- d$Post_Semester_GPA

# Extração das variáveis complementares.
gpa_anterior <- d$Pre_Semester_GPA
horas_estudo <- d$Traditional_Study_Hours

# Quantidade final de observações válidas.
n <- nrow(d)

cat("\nRegistros válidos após a remoção de valores ausentes:", n, "\n")
cat("Registros removidos:", nrow(dados) - n, "\n")

# ============================================================================
# ETAPA 2 - ESTATÍSTICAS DESCRITIVAS
# ============================================================================

# Função para calcular as principais medidas descritivas.
resumo <- function(v) {
  c(
    n = length(v),
    media = mean(v),
    desvio_padrao = sd(v),
    minimo = min(v),
    primeiro_quartil = unname(quantile(v, 0.25)),
    mediana = median(v),
    terceiro_quartil = unname(quantile(v, 0.75)),
    maximo = max(v)
  )
}

# Aplicação da função às variáveis de interesse.
descritivas <- rbind(
  Horas_IA = resumo(x),
  GPA_posterior = resumo(y),
  GPA_anterior = resumo(gpa_anterior),
  Horas_estudo = resumo(horas_estudo)
)

# Exibição dos resultados.
print(round(descritivas, 5))

# Interpretação das médias.
cat("\nINTERPRETAÇÃO DAS ESTATÍSTICAS:\n")

cat(
  sprintf(
    "Média de horas semanais de IA: %.2f horas.\n",
    mean(x)
  )
)

cat(
  sprintf(
    "Média do GPA anterior: %.2f.\n",
    mean(gpa_anterior)
  )
)

cat(
  sprintf(
    "Média do GPA posterior: %.2f.\n",
    mean(y)
  )
)

# Comparação entre o desempenho acadêmico anterior e posterior.
diferenca_gpa <- mean(y) - mean(gpa_anterior)

cat("\nComparação entre GPA anterior e posterior:\n")

if (diferenca_gpa > 0) {
  cat(
    sprintf(
      "O GPA médio aumentou %.4f pontos.\n",
      diferenca_gpa
    )
  )
} else if (diferenca_gpa < 0) {
  cat(
    sprintf(
      "O GPA médio diminuiu %.4f pontos.\n",
      abs(diferenca_gpa)
    )
  )
} else {
  cat("O GPA médio permaneceu igual.\n")
}

# ============================================================================
# ETAPA 3 - ANÁLISE DA CORRELAÇÃO DE PEARSON
# ============================================================================

# Hipóteses estatísticas:
#
# H0: rho = 0
# Não existe correlação linear populacional entre as variáveis.
#
# H1: rho != 0
# Existe correlação linear populacional entre as variáveis.
#
# Teste bilateral, com nível de significância de 5%.

# Cálculo do coeficiente de correlação de Pearson.
r <- cor(x, y, method = "pearson")

# Cálculo de t.
t_calculado <- r * sqrt((n - 2) / (1 - r^2))

# Graus de liberdade.
gl <- n - 2

# Cálculo do p-valor bilateral.
p_manual <- 2 * pt(-abs(t_calculado), df = gl)

# Cálculo do intervalo de confiança de 95% utilizando
# a transformação z de Fisher.

if (abs(r) < 1) {
  
  z_fisher <- atanh(r)
  
  erro_padrao_z <- 1 / sqrt(n - 3)
  
  z_critico <- qnorm(1 - alpha / 2)
  
  ic_r <- tanh(
    z_fisher + c(-1, 1) * z_critico * erro_padrao_z
  )
  
} else {
  ic_r <- c(r, r)
}

# Realização do teste de Pearson utilizando a função do R.
teste_pearson <- cor.test(
  x,
  y,
  method = "pearson",
  alternative = "two.sided",
  conf.level = 1 - alpha
)

# Exibição dos resultados.
cat("\nRESULTADOS DO TESTE DE PEARSON:\n")

cat(sprintf("Coeficiente de correlação (r): %.8f\n", r))
cat(sprintf("Estatística t: %.5f\n", t_calculado))
cat(sprintf("Graus de liberdade: %d\n", gl))
cat(sprintf("Valor-p: %.10g\n", p_manual))

cat(
  sprintf(
    "Intervalo de confiança de 95%%: [%.7f; %.7f]\n",
    ic_r[1],
    ic_r[2]
  )
)

cat(sprintf("Coeficiente de determinação (r²): %.8f\n", r^2))

# Exibição do resultado completo da função cor.test().
cat("\nResultado da função cor.test():\n")
print(teste_pearson)


# ----------------------------------------------------------------------------
# 3.1 - DECISÃO DO TESTE DE HIPÓTESES
# ----------------------------------------------------------------------------

cat("\nDECISÃO ESTATÍSTICA:\n")

if (p_manual < alpha) {
  
  cat("REJEITAR H0.\n")
  cat("Existe evidência estatística de correlação linear entre as variáveis.\n")
  
} else {
  
  cat("NÃO REJEITAR H0.\n")
  cat("Não existe evidência estatística suficiente de correlação linear entre as variáveis.\n")
  
}


# ----------------------------------------------------------------------------
# 3.2 - INTERPRETAÇÃO DA INTENSIDADE E DIREÇÃO DA CORRELAÇÃO
# ----------------------------------------------------------------------------

cat("\nINTERPRETAÇÃO DA CORRELAÇÃO:\n")

# A classificação utiliza o valor absoluto de r para identificar
# a intensidade, enquanto o sinal indica a direção da associação.

if (abs(r) < 0.10) {
  
  cat("A correlação apresenta intensidade desprezível.\n")
  
} else if (abs(r) < 0.30) {
  
  cat("A correlação apresenta intensidade fraca.\n")
  
} else if (abs(r) < 0.50) {
  
  cat("A correlação apresenta intensidade moderada.\n")
  
} else if (abs(r) < 0.70) {
  
  cat("A correlação apresenta intensidade forte.\n")
  
} else {
  
  cat("A correlação apresenta intensidade muito forte.\n")
  
}

if (r > 0) {
  
  cat("A direção da correlação é positiva.\n")
  cat("Maiores valores de uso de IA estão associados a maiores valores de GPA.\n")
  
} else if (r < 0) {
  
  cat("A direção da correlação é negativa.\n")
  cat("Maiores valores de uso de IA estão associados a menores valores de GPA.\n")
  
} else {
  
  cat("O coeficiente indica ausência de associação linear na amostra.\n")
  
}

# ============================================================================
# ETAPA 4 - REGRESSÃO LINEAR SIMPLES
# ============================================================================

# Objetivo:
# Verificar se as horas semanais de uso de IA generativa
# ajudam a explicar estatisticamente a variação do GPA posterior.
#
# Modelo:
#
# GPA posterior = beta0 + beta1 * Horas de IA + erro
#
# beta0: intercepto da regressão.
# beta1: variação média estimada no GPA para cada hora adicional de IA.

# Construção do modelo de regressão linear simples.
modelo_simples <- lm(
  Post_Semester_GPA ~ Weekly_GenAI_Hours,
  data = d
)

# Resumo estatístico completo do modelo.
resultado_modelo <- summary(modelo_simples)

print(resultado_modelo)


# ----------------------------------------------------------------------------
# 4.1 - EXTRAÇÃO DOS COEFICIENTES DA REGRESSÃO
# ----------------------------------------------------------------------------

# Extração do intercepto e do coeficiente angular.
beta0 <- coef(modelo_simples)[1]
beta1 <- coef(modelo_simples)[2]

# Extração do valor-p associado ao coeficiente angular.
p_beta1 <- resultado_modelo$coefficients[2, 4]

# Extração do coeficiente de determinação.
r2 <- resultado_modelo$r.squared

# Extração do R² ajustado.
r2_ajustado <- resultado_modelo$adj.r.squared

# Erro-padrão residual do modelo.
erro_residual <- resultado_modelo$sigma

# Intervalo de confiança de 95% dos coeficientes.
ic_coeficientes <- confint(
  modelo_simples,
  level = 1 - alpha
)

cat("\nRESULTADOS DOS COEFICIENTES:\n")

cat(sprintf("Intercepto (beta0): %.6f\n", beta0))
cat(sprintf("Coeficiente angular (beta1): %.6f\n", beta1))

cat(
  sprintf(
    "IC 95%% do intercepto: [%.6f; %.6f]\n",
    ic_coeficientes[1, 1],
    ic_coeficientes[1, 2]
  )
)

cat(
  sprintf(
    "IC 95%% do coeficiente angular: [%.6f; %.6f]\n",
    ic_coeficientes[2, 1],
    ic_coeficientes[2, 2]
  )
)

cat(sprintf("R²: %.6f\n", r2))
cat(sprintf("R² ajustado: %.6f\n", r2_ajustado))
cat(sprintf("Erro-padrão residual: %.6f\n", erro_residual))


# ----------------------------------------------------------------------------
# 4.2 - INTERPRETAÇÃO DO COEFICIENTE ANGULAR
# ----------------------------------------------------------------------------

cat("\nINTERPRETAÇÃO DO COEFICIENTE ANGULAR:\n")

if (beta1 > 0) {
  
  cat(
    sprintf(
      "Para cada hora adicional de uso semanal de IA, o GPA posterior apresenta um aumento médio estimado de %.6f pontos.\n",
      beta1
    )
  )
  
} else if (beta1 < 0) {
  
  cat(
    sprintf(
      "Para cada hora adicional de uso semanal de IA, o GPA posterior apresenta uma redução média estimada de %.6f pontos.\n",
      abs(beta1)
    )
  )
  
} else {
  
  cat("O coeficiente angular é igual a zero.\n")
  cat("O modelo não indica variação linear estimada do GPA em função das horas de IA.\n")
  
}


# ----------------------------------------------------------------------------
# 4.3 - SIGNIFICÂNCIA ESTATÍSTICA DO COEFICIENTE ANGULAR
# ----------------------------------------------------------------------------

# Hipóteses:
#
# H0: beta1 = 0
# As horas de uso de IA não apresentam associação linear significativa
# com o GPA posterior no modelo.
#
# H1: beta1 != 0
# As horas de uso de IA apresentam associação linear significativa
# com o GPA posterior no modelo.

cat("\nSIGNIFICÂNCIA DO COEFICIENTE ANGULAR:\n")

cat(sprintf("Valor-p do coeficiente angular: %.10g\n", p_beta1))

if (p_beta1 < alpha) {
  
  cat("REJEITAR H0.\n")
  cat("O coeficiente angular é estatisticamente significativo.\n")
  cat("As horas semanais de IA apresentam associação linear significativa com o GPA posterior.\n")
  
} else {
  
  cat("NÃO REJEITAR H0.\n")
  cat("O coeficiente angular não é estatisticamente significativo.\n")
  cat("Não há evidência suficiente de associação linear entre as horas de IA e o GPA posterior.\n")
  
}


# ----------------------------------------------------------------------------
# 4.4 - INTERPRETAÇÃO DO COEFICIENTE DE DETERMINAÇÃO (R²)
# ----------------------------------------------------------------------------

cat("\nINTERPRETAÇÃO DO COEFICIENTE DE DETERMINAÇÃO:\n")

cat(
  sprintf(
    "O modelo explica %.2f%% da variabilidade observada no GPA posterior.\n",
    r2 * 100
  )
)

cat(
  sprintf(
    "Os outros %.2f%% da variabilidade não são explicados pelo modelo.\n",
    (1 - r2) * 100
  )
)

if (r2 < 0.10) {
  
  cat("O poder explicativo do modelo é baixo.\n")
  
} else if (r2 < 0.30) {
  
  cat("O modelo apresenta poder explicativo limitado.\n")
  
} else if (r2 < 0.50) {
  
  cat("O modelo apresenta poder explicativo moderado.\n")
  
} else {
  
  cat("O modelo apresenta poder explicativo elevado.\n")
  
}

# ----------------------------------------------------------------------------
# 4.5 - SIGNIFICÂNCIA GERAL DA REGRESSÃO
# ----------------------------------------------------------------------------

f_calculado <- resultado_modelo$fstatistic[1]

gl_numerador <- resultado_modelo$fstatistic[2]
gl_denominador <- resultado_modelo$fstatistic[3]

p_modelo <- pf(
  f_calculado,
  df1 = gl_numerador,
  df2 = gl_denominador,
  lower.tail = FALSE
)

cat("\nSIGNIFICÂNCIA GERAL DO MODELO:\n")

cat(sprintf("Estatística F: %.6f\n", f_calculado))
cat(sprintf("Graus de liberdade: %.0f e %.0f\n",
            gl_numerador, gl_denominador))
cat(sprintf("Valor-p do modelo: %.10g\n", p_modelo))

if (p_modelo < alpha) {
  
  cat("REJEITAR H0.\n")
  cat("O modelo de regressão é estatisticamente significativo.\n")
  
} else {
  
  cat("NÃO REJEITAR H0.\n")
  cat("O modelo de regressão não é estatisticamente significativo.\n")
  
}

# ============================================================================
# ETAPA 5 - VISUALIZAÇÃO DAS DISTRIBUIÇÕES E RELAÇÃO ENTRE VARIÁVEIS
# ============================================================================

# Gráfico 1: distribuição das horas semanais de IA.
hist(
  x,
  breaks = 40,
  col = "lightblue",
  main = "Distribuição das horas semanais de IA",
  xlab = "Horas semanais de IA",
  ylab = "Frequência"
)

# Gráfico 2: distribuição do GPA posterior.
hist(
  y,
  breaks = 40,
  col = "lightgreen",
  main = "Distribuição do GPA posterior",
  xlab = "GPA posterior",
  ylab = "Frequência"
)

# Gráfico 3: dispersão entre horas de IA e GPA posterior.

set.seed(42)

idx <- sample.int(
  n,
  min(6000L, n)
)

plot(
  x[idx],
  y[idx],
  pch = 16,
  cex = 0.4,
  col = rgb(0.2, 0.4, 0.7, 0.2),
  xlab = "Horas semanais de IA",
  ylab = "GPA posterior",
  main = "Relação entre uso de IA e desempenho acadêmico"
)

# Adiciona a reta de regressão estimada com todos os registros.
abline(
  modelo_simples,
  col = "red",
  lwd = 2
)

legend(
  "bottomleft",
  legend = "Regressão linear (todos os registros)",
  col = "red",
  lty = 1,
  lwd = 2,
  bty = "n"
)


# ============================================================================
# ETAPA 6 - SÍNTESE E CONCLUSÃO FINAL
# ============================================================================

cat("\n1. RESULTADO DA CORRELAÇÃO:\n")

if (p_manual < alpha) {
  
  cat("Foi identificada uma correlação linear estatisticamente significativa.\n")
  
  if (r > 0) {
    cat("A associação observada é positiva.\n")
  } else {
    cat("A associação observada é negativa.\n")
  }
  
} else {
  
  cat("Não foi identificada correlação linear estatisticamente significativa.\n")
  
}

cat("\n2. RESULTADO DA REGRESSÃO:\n")

if (p_beta1 < alpha) {
  
  cat("A variável horas semanais de IA apresenta associação estatisticamente significativa com o GPA posterior.\n")
  
  if (beta1 > 0) {
    cat("A associação estimada pela regressão é positiva.\n")
  } else {
    cat("A associação estimada pela regressão é negativa.\n")
  }
  
} else {
  
  cat("A regressão não encontrou evidência estatística suficiente de associação linear entre as variáveis.\n")
  
}

cat("\n3. PODER EXPLICATIVO DO MODELO:\n")

cat(
  sprintf(
    "O modelo apresenta R² de %.4f, explicando %.2f%% da variabilidade do GPA posterior.\n",
    r2,
    r2 * 100
  )
)

cat("\n4. EQUAÇÃO ESTIMADA DA REGRESSÃO:\n")

cat(
  sprintf(
    "GPA posterior = %.6f %+.6f * Horas semanais de IA\n",
    beta0,
    beta1
  )
)
