📊 Análise de Hipóteses: Horas de IA Generativa e Desempenho Acadêmico
📌 Sobre o projeto

Este projeto tem como objetivo investigar a relação entre o uso semanal de Inteligência Artificial Generativa (IA Generativa) e o desempenho acadêmico dos estudantes.

A análise utiliza técnicas estatísticas para verificar se existe associação entre a quantidade de horas semanais dedicadas ao uso de ferramentas de IA generativa e o desempenho acadêmico após o semestre, representado pela variável Post-Semester GPA.

Por meio de estatísticas descritivas, testes de hipóteses, correlação de Pearson e regressão linear simples, busca-se compreender se o uso dessas tecnologias apresenta alguma relação estatisticamente significativa com o desempenho dos estudantes.

🎯 Objetivos
Investigar a relação entre as horas semanais de utilização de IA generativa e o desempenho acadêmico.
Analisar as características gerais dos dados por meio de estatísticas descritivas.
Verificar a existência de correlação linear entre o uso de IA e o GPA posterior.
Avaliar se as horas de utilização de IA apresentam associação estatisticamente significativa com o desempenho acadêmico.
Construir um modelo de regressão linear simples para avaliar o poder explicativo dessa relação.
Apresentar visualizações que auxiliem na interpretação dos resultados.
🗂️ Estrutura dos dados

O projeto utiliza um arquivo CSV denominado Projeto_Estatistica.csv.

As principais variáveis utilizadas na análise são:

Variável	Descrição
Student_ID	Identificador do estudante
Weekly_GenAI_Hours	Quantidade de horas semanais dedicadas ao uso de IA generativa
Post_Semester_GPA	Desempenho acadêmico após o semestre
Pre_Semester_GPA	Desempenho acadêmico antes do semestre
Traditional_Study_Hours	Quantidade de horas dedicadas aos métodos tradicionais de estudo

As variáveis complementares permitem contextualizar o desempenho acadêmico e comparar as médias do GPA antes e depois do semestre.

🧪 Metodologia estatística

A análise foi organizada em etapas, utilizando procedimentos estatísticos implementados na linguagem R.

1. Configuração e preparação dos dados

Inicialmente, é realizada a leitura do arquivo CSV e a definição do nível de significância dos testes estatísticos.

São executadas as seguintes verificações:

Presença de todas as variáveis necessárias.
Quantidade de registros e colunas.
Identificação de valores ausentes.
Verificação de linhas duplicadas.
Verificação de identificadores de estudantes duplicados.
Remoção de registros com valores ausentes nas variáveis utilizadas.

O nível de significância adotado é:

α = 0,05 (5%)

2. Estatísticas descritivas

São calculadas as principais medidas descritivas para as variáveis de interesse:

Quantidade de observações.
Média.
Desvio-padrão.
Valor mínimo.
Primeiro quartil.
Mediana.
Terceiro quartil.
Valor máximo.

Também é realizada uma comparação entre o GPA médio anterior e posterior ao semestre, buscando identificar possíveis variações no desempenho acadêmico.

3. Teste de correlação de Pearson

O coeficiente de correlação de Pearson é utilizado para investigar a existência de uma relação linear entre as horas semanais de uso de IA generativa e o GPA posterior.

Hipóteses do teste:

H₀: ρ = 0 — Não existe correlação linear populacional entre as variáveis.
H₁: ρ ≠ 0 — Existe correlação linear populacional entre as variáveis.

O teste é bilateral, considerando um nível de significância de 5%.

São calculados:

Coeficiente de correlação de Pearson (r).
Estatística t.
Graus de liberdade.
Valor-p.
Intervalo de confiança de 95%.
Coeficiente de determinação (r²).

A decisão estatística segue o critério:

Se p-valor < 0,05, rejeita-se H₀.
Se p-valor ≥ 0,05, não se rejeita H₀.

Também é realizada uma classificação da intensidade da correlação, considerando seu valor absoluto, e da direção da associação, considerando seu sinal.

4. Regressão linear simples

É desenvolvido um modelo de regressão linear simples para avaliar a associação entre as horas semanais de utilização de IA generativa e o GPA posterior.

Equação do modelo:

GPA posterior = β₀ + β₁ × Horas semanais de IA + ε

Onde:

β₀ (intercepto): valor estimado do GPA quando as horas de uso de IA são iguais a zero.
β₁ (coeficiente angular): variação média estimada no GPA para cada hora adicional de utilização semanal de IA.
ε: termo de erro aleatório.

São avaliados:

Coeficientes da regressão.
Intervalos de confiança de 95%.
Valor-p do coeficiente angular.
Coeficiente de determinação (R²).
R² ajustado.
Erro-padrão residual.
Estatística F e significância geral do modelo.

Hipóteses para o coeficiente angular:

H₀: β₁ = 0 — Não existe associação linear estatisticamente significativa entre as horas de IA e o GPA posterior no modelo.
H₁: β₁ ≠ 0 — Existe associação linear estatisticamente significativa entre as variáveis.

A interpretação do R² permite avaliar a proporção da variabilidade observada no GPA posterior explicada pelo modelo.

5. Visualização dos resultados

São construídos três gráficos para auxiliar na interpretação dos dados:

Histograma das horas semanais de IA: apresenta a distribuição da quantidade de horas de utilização de IA generativa.
Histograma do GPA posterior: apresenta a distribuição do desempenho acadêmico após o semestre.
Gráfico de dispersão: demonstra a relação entre as horas semanais de IA e o GPA posterior, acompanhado da reta de regressão linear.

Para melhorar a visualização, o gráfico de dispersão utiliza uma amostra de até 6.000 observações, enquanto a reta de regressão é estimada com todos os registros válidos.

6. Síntese e conclusão

Ao final da execução, o programa apresenta uma síntese dos principais resultados:

Resultado do teste de correlação de Pearson.
Direção da associação observada.
Resultado da regressão linear.
Significância estatística do coeficiente angular.
Poder explicativo do modelo (R²).
Equação estimada da regressão.

Essa etapa permite reunir as evidências estatísticas para responder ao objetivo central do projeto.

🛠️ Tecnologias utilizadas
R: linguagem de programação utilizada para a análise estatística.
RStudio: ambiente recomendado para desenvolvimento e execução do código.
CSV: formato utilizado para armazenamento e leitura dos dados.
Pacotes nativos do R: funções estatísticas e gráficas, como cor(), cor.test(), lm(), summary(), confint(), hist() e plot().

Não é necessária a instalação de pacotes externos, pois as funções utilizadas fazem parte da instalação padrão do R.

▶️ Como executar o projeto
Pré-requisitos
R instalado no computador.
RStudio (recomendado).
Arquivo Projeto_Estatistica.csv disponível localmente.
1. Clone o repositório
bash
git clone https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git

2. Acesse a pasta do projeto
bash
cd SEU-REPOSITORIO

3. Disponibilize o arquivo CSV

Coloque o arquivo Projeto_Estatistica.csv na pasta do projeto.

Recomenda-se substituir o caminho absoluto utilizado no código por um caminho relativo:

r
dados <- read.csv("Projeto_Estatistica.csv")

4. Execute o script

Abra o arquivo R no RStudio e execute o código.

O programa realizará automaticamente as etapas de preparação dos dados, análise descritiva, testes estatísticos, regressão linear, visualizações e conclusão.

📈 Resultados esperados

Ao executar o projeto com uma base de dados válida, serão apresentados:

Relatório de qualidade e preparação dos dados.
Tabela de estatísticas descritivas.
Resultados completos do teste de correlação de Pearson.
Intervalos de confiança e valores-p.
Resumo do modelo de regressão linear.
Interpretação dos coeficientes e do R².
Teste de significância geral da regressão.
Gráficos de distribuição e relacionamento entre variáveis.
Síntese estatística final.

Os resultados numéricos dependem dos dados presentes no arquivo CSV e são calculados automaticamente durante a execução.

⚠️ Considerações importantes

A existência de correlação ou associação estatisticamente significativa não implica necessariamente uma relação de causalidade.

Portanto, mesmo que os resultados indiquem uma associação entre o uso de IA generativa e o desempenho acadêmico, não é possível concluir, exclusivamente com essas análises, que a utilização de IA causa aumento ou redução no GPA.

Além disso, o modelo de regressão simples considera apenas as horas semanais de IA como variável explicativa, não controlando outros fatores que podem influenciar o desempenho acadêmico, como hábitos de estudo, conhecimento prévio e características individuais dos estudantes.

👥 Conclusão do projeto

Este projeto aplica conceitos fundamentais de Estatística para investigar a relação entre o uso de Inteligência Artificial Generativa e o desempenho acadêmico.

A utilização de correlação de Pearson e regressão linear simples permite avaliar a direção, a intensidade e a significância estatística da associação entre as variáveis estudadas.

Dessa forma, a análise contribui para uma compreensão mais fundamentada da relação entre tecnologias de IA generativa e desempenho acadêmico, utilizando métodos quantitativos e evidências estatísticas.

Projeto acadêmico de Estatística — Análise de Hipóteses

Tema: Horas de IA Generativa e Desempenho Acadêmico
Linguagem: R
Nível de significância: 5%
