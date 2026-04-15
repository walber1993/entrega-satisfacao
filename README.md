# 📦 Impacto do Atraso na Entrega na Satisfação do Cliente

## 📊 Visão Geral

Este projeto tem como objetivo analisar como o prazo de entrega impacta diretamente a satisfação do cliente em um contexto de e-commerce.

Através da construção de um dashboard no Power BI, foi possível identificar padrões de comportamento, gargalos operacionais e oportunidades de melhoria com base em dados reais.

---

## 🎯 Problema de Negócio

Em operações de e-commerce, atrasos na entrega são frequentemente associados a reclamações de clientes.

A questão central deste projeto é:

**"Qual o impacto real dos atrasos na satisfação do cliente e onde devemos atuar para melhorar a experiência?"**

---

## 🧠 Principais Insights

* Pedidos atrasados apresentam menor nota média de avaliação
* Avaliações baixas (1 e 2) estão concentradas em pedidos com atraso
* O problema não é generalizado: está concentrado em regiões e sellers específicos
* Ações direcionadas podem gerar melhorias significativas sem necessidade de mudanças estruturais amplas

---

## 📌 Estrutura do Dashboard

O dashboard foi organizado com base em storytelling para facilitar a tomada de decisão:

### 🔹 Filtros

* Estado
* Cidade
* Seller
* Score

### 🔹 KPIs (Visão Geral)

* Total de pedidos
* Percentual de pedidos atrasados
* Tempo médio de entrega
* Nota média dos clientes
* Impacto do atraso na satisfação

### 🔹 Análises Principais

* Comparação entre pedidos atrasados vs no prazo
* Distribuição das avaliações por status de entrega
* Análise geográfica de atrasos
* Top 10 sellers com maior índice de atraso

---

## ⚙️ Tecnologias Utilizadas

* Power BI
* DAX (Data Analysis Expressions)
* SQL (extração e transformação dos dados)

---

## 🛠️ Modelagem de Dados

A base foi construída a partir da junção de múltiplas tabelas:

* Pedidos (orders)
* Itens de pedido (order_items)
* Avaliações (order_reviews)
* Clientes (customers)

Gerando uma tabela fato consolidada:

**fato_entregas_satisfacao**

---

## 📈 Exemplo de Medida DAX

```DAX
Impacto Atraso = 
VAR Media_Atrasado =
    CALCULATE(
        AVERAGE(fato_entregas_satisfacao[score]),
        fato_entregas_satisfacao[flag_atraso] = "Atrasado",
        REMOVEFILTERS(fato_entregas_satisfacao[score])
    )

VAR Media_NoPrazo =
    CALCULATE(
        AVERAGE(fato_entregas_satisfacao[score]),
        fato_entregas_satisfacao[flag_atraso] = "No prazo",
        REMOVEFILTERS(fato_entregas_satisfacao[score])
    )

RETURN
Media_NoPrazo - Media_Atrasado
```

---

## 🚀 Recomendações de Negócio

Com base na análise, as principais ações sugeridas são:

* Monitorar sellers com alto índice de atraso
* Revisar prazos logísticos em regiões críticas
* Implementar alertas preventivos para pedidos em risco
* Reavaliar SLAs com parceiros logísticos
* Criar estratégias de retenção para clientes impactados

---


## 🧩 Aprendizados

Este projeto reforça a importância de:

* Entender o contexto de negócio além dos dados
* Construir análises com foco em tomada de decisão
* Aplicar storytelling em dashboards
* Dominar contexto de filtro e medidas DAX

---

## 📬 Contato

Se quiser trocar ideias ou discutir o projeto:

* LinkedIn: https://www.linkedin.com/in/walberlisboalucas/

---

## ⭐ Contribuição

Sinta-se à vontade para sugerir melhorias ou abrir issues.
