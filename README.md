# Classificação de variedades de feijão com Análise Discriminante Linear

[![Relatório](https://img.shields.io/badge/Relat%C3%B3rio-online-1F4E79?style=for-the-badge)](https://gleidson-stats.github.io/dry-bean-classification/)
![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge&logo=r&logoColor=white)
![Quarto](https://img.shields.io/badge/Quarto-39729E?style=for-the-badge)

📄 **[Leia o relatório completo](https://gleidson-stats.github.io/dry-bean-classification/)**

## O problema

A triagem de sementes por variedade ainda é feita visualmente por especialistas: é um processo lento e sujeito a erro. A pergunta deste projeto é se **um modelo estatístico simples e interpretável** consegue identificar a variedade de um grão de feijão usando apenas medidas extraídas de imagens.

## Dados

*Dry Bean Dataset* (Koklu & Ozkan, 2020): **13.611 grãos** de **7 variedades**, com **16 medidas** de tamanho e forma obtidas por visão computacional.

## Método

1. **Seleção de variáveis:** a análise de correlação mostrou dois blocos de medidas quase idênticas. Removendo as redundantes, o número de variáveis caiu de 16 para 9.
2. **Validação:** divisão estratificada entre treino (70%) e teste (30%), com padronização calculada só no treino para evitar vazamento de informação.
3. **Modelo:** Análise Discriminante Linear (LDA), avaliada por acurácia, Kappa, sensibilidade e especificidade por classe e curvas ROC.
4. **Comparação:** LDA com todas as 16 variáveis e árvore de decisão (CART) com as mesmas 9 variáveis e a mesma divisão.

## Resultados

| Modelo | Acurácia | Kappa |
|---|---|---|
| **LDA (9 variáveis)** | **89,4%** | **0,872** |
| LDA (16 variáveis) | 89,8% | 0,877 |
| Árvore de decisão (9 variáveis) | 87,0% | 0,843 |

- **AUC média de 0,992** (um-contra-todos).
- A variedade **Bombay** foi classificada perfeitamente.
- A maior confusão ocorreu entre **Dermason e Sira**, variedades de formato muito parecido.
- Reduzir de 16 para 9 variáveis custou apenas **0,4 ponto percentual** de acurácia.

## Onde isso se aplica

O mesmo fluxo (medidas numéricas → seleção de variáveis → classificador validado em dados novos) serve para **controle de qualidade na produção**, **classificação de clientes ou produtos** e **apoio a diagnóstico**. Nesses casos, um modelo interpretável facilita explicar a decisão para quem vai usá-la.

## Como reproduzir

```bash
git clone https://github.com/Gleidson-Stats/dry-bean-classification
cd dry-bean-classification
quarto render
```

São necessários o [Quarto](https://quarto.org) e o R com os pacotes `MASS`, `caret`, `rpart`, `pROC`, `ggplot2`, `patchwork`, `corrplot`, `knitr`, `rmarkdown` e `readxl`. Na primeira execução, os dados são baixados do [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/602/dry+bean+dataset). O relatório é publicado automaticamente pelo GitHub Actions a cada push na `main`.

| Arquivo | Conteúdo |
|---|---|
| `index.qmd` | Relatório completo: código, texto, tabelas e gráficos |
| `R/dados.R` | Download e carregamento dos dados |
| `.github/workflows/publish.yml` | Renderização e publicação no GitHub Pages |

## Referência dos dados

KOKLU, M.; OZKAN, I. A. Multiclass classification of dry beans using computer vision and machine learning techniques. *Computers and Electronics in Agriculture*, v. 174, 105507, 2020. Dados sob licença [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

---

**Gleidson Soares · [G Soares Analytics](https://gleidson-stats.github.io)**: estatística e engenharia de dados para pesquisadores e pequenas empresas.
