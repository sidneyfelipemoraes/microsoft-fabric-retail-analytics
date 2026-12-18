# Microsoft Fabric | Retail Analytics
### End-to-End Data Engineering, Data Quality & Business Intelligence

Projeto técnico de analytics end-to-end desenvolvido com **Microsoft Fabric**, simulando uma operação de varejo omnichannel. A solução percorre o ciclo de dados desde arquivos CSV de origem até uma camada analítica dimensional e relatórios executivos no Power BI.

> **Objetivo:** demonstrar, em um cenário prático, conhecimentos de engenharia de dados, arquitetura Medallion, qualidade de dados, Lakehouse, Data Warehouse, modelagem dimensional, SQL, PySpark e Business Intelligence.

---

## Visão geral da solução

A arquitetura utiliza a abordagem **Medallion (Bronze, Silver e Gold)**:

1. **Bronze — Ingestão:** preservação dos arquivos de origem e ingestão em tabelas Delta no Lakehouse.
2. **Silver — Qualidade e transformação:** padronização, deduplicação, validações, enriquecimento e segregação de registros inválidos em quarentena.
3. **Gold — Consumo analítico:** dimensões, tabela fato e views SQL no Warehouse, disponibilizadas para o modelo semântico e Power BI.

### Arquitetura

Consulte o diagrama completo:

[**Abrir diagrama da arquitetura Microsoft Fabric (PDF)**](Arquitetura%20e%20Documenta%C3%A7%C3%A3o/Arquitetura_Microsoft_Fabric_Retail_Analytics.pdf)

[**Abrir documentação técnica completa (PDF)**](Arquitetura%20e%20Documenta%C3%A7%C3%A3o/Documentacao_Tecnica_Retail_Analytics_Microsoft_Fabric.pdf)

---

## Tecnologias e componentes

| Tecnologia / componente | Utilização no projeto |
|---|---|
| Microsoft Fabric | Plataforma integrada de dados e analytics |
| Lakehouse | Armazenamento das camadas Bronze e Silver |
| Delta Lake | Persistência das tabelas do Lakehouse |
| Python / PySpark | Ingestão, transformação e validação |
| SQL | Construção e consulta do Data Warehouse |
| Fabric Warehouse | Camada Gold e modelo dimensional |
| Dataflow Gen2 / Power Query | Transformação low-code de dados de clientes |
| Data Pipeline | Desenho demonstrativo de orquestração |
| Semantic Model | Modelo semântico para análise |
| Power BI / DAX | Indicadores e relatórios analíticos |

---

## 1. Lakehouse — Bronze e Silver

### Bronze: ingestão dos dados de origem

Cinco arquivos CSV fictícios são utilizados como fontes. Os dados são preservados na ingestão e armazenados em tabelas Delta.

| Tabela | Registros |
|---|---:|
| `bronze_customers` | 610 |
| `bronze_products` | 155 |
| `bronze_stores` | 30 |
| `bronze_orders` | 4.220 |
| `bronze_order_items` | 10.614 |

**Estrutura do Lakehouse**

![Lakehouse - tabelas](Lakehouse/LK_RETAIL_ANALYTICS.png)

**Arquivos e dados de origem**

![Lakehouse - arquivos](Lakehouse/LK_RETAIL_ANALYTICS_FILES.png)

### Silver: qualidade, transformação e quarentena

A camada Silver aplica regras de tratamento e validação, mantendo separados os registros aprovados e os registros que precisam de análise.

| Tabela Silver | Registros válidos |
|---|---:|
| `silver_customers` | 588 |
| `silver_products` | 146 |
| `silver_stores` | 30 |
| `silver_orders` | 3.609 |
| `silver_order_items` | 8.195 |
| **Total** | **12.568** |

**Registros direcionados para quarentena:** 2.996.

Os controles contemplam, entre outros pontos:

- Identificação e tratamento de duplicidades.
- Padronização de campos e formatos.
- Validação de campos obrigatórios e datas.
- Verificação de chaves estrangeiras e integridade referencial.
- Identificação de valores inconsistentes.
- Segregação de registros inválidos para análise, sem correção manual dos arquivos de origem.

### Notebooks PySpark

Os notebooks estão disponíveis na pasta [`Notebooks/`](Notebooks/):

| Notebook | Responsabilidade |
|---|---|
| `NB_01_INGESTAO_BRONZE` | Ingestão das fontes na Bronze |
| `NB_02_SILVER_DATA_QUALITY` | Regras e verificações de qualidade |
| `NB_03_ETL_SILVER_CUSTOMERS` | Transformação de clientes |
| `NB_04_ETL_SILVER_PRODUCTS` | Transformação de produtos |
| `NB_05_ETL_SILVER_STORES` | Transformação de lojas |
| `NB_06_ETL_SILVER_ORDERS` | Transformação de pedidos |
| `NB_07_ETL_SILVER_ORDER_ITEMS` | Transformação dos itens de pedido |
| `NB_08_VALIDACAO_FINAL_SILVER` | Validação final da camada Silver |

---

## 2. Warehouse — Gold

A camada Gold foi construída no Fabric Warehouse com um modelo dimensional em **Star Schema**.

### Modelo dimensional

**Dimensões**
- `dim_customer`
- `dim_product`
- `dim_store`
- `dim_date`

**Tabela fato**
- `fact_sales`

A granularidade da tabela fato é de **um registro por item de pedido**. A tabela contém 8.195 registros.

![Warehouse - estrutura](Warehouse/WH_RETAIL_ANALYTICS.png)

![Warehouse - SQL](Warehouse/WH_RETAIL_ANALYTICS_SQL.png)

### Scripts SQL

Os scripts de criação e estruturação estão organizados na pasta [`Warehouse/`](Warehouse/):

- Criação das dimensões.
- Criação da dimensão calendário.
- Criação da tabela fato de vendas.
- Criação de views analíticas.
- Definição de constraints e validações.

### Views analíticas

- `vw_orders`
- `vw_sales_daily`
- `vw_sales_by_channel`
- `vw_sales_by_category`
- `vw_sales_by_store`

As constraints de chave foram declaradas como `NOT ENFORCED`, conforme o comportamento do Fabric Warehouse. A integridade foi verificada por consultas de auditoria.

---

## 3. Dataflow Gen2

Foi criado o fluxo `DF_RETAIL_CUSTOMERS`, consumindo a tabela Silver de clientes e aplicando transformações com Power Query:

- Limpeza e remoção de espaços em campos textuais.
- Padronização de siglas de estado.
- Criação do campo `customer_location_status` para classificar informações de localização como completas ou incompletas.

O resultado foi direcionado à tabela `gold_customers_dataflow` no Lakehouse, como demonstração de transformação low-code. Essa tabela não substitui a dimensão `dim_customer` do Warehouse.

![Dataflow Gen2](Data%20Flow/DF_RETAIL_ANALYTICS.png)

Artefatos disponíveis: imagem de configuração e arquivo de fluxo `.pqt` na pasta [`Data Flow/`](Data%20Flow/).

---

## 4. Data Pipeline — Orquestração

Foi elaborado o pipeline `PL_RETAIL_DAILY`, com desenho de atividades para representar o fluxo de ingestão, transformação, processamento SQL, validação, atualização semântica e caminhos de falha.

![Data Pipeline](Data%20Pipeline/DF_RETAIL_DAILY.png)

O arquivo de definição exportado está disponível em [`Data Pipeline/PL_RETAIL_DAILY.json`](Data%20Pipeline/PL_RETAIL_DAILY.json).

> **Escopo demonstrativo:** o pipeline foi configurado visualmente, mas não foi executado nem agendado. A orquestração operacional completa ainda exige configuração de conexões, credenciais, atividades executáveis, parâmetros, monitoramento e política de retentativas. A imagem e o JSON documentam o desenho, não uma execução produtiva.

---

## 5. Modelo semântico e Power BI

O modelo semântico `SM_RETAIL_ANALYTICS` utiliza a tabela fato `fact_sales` relacionada às quatro dimensões, com relacionamentos ativos de um-para-muitos e direção de filtro única.

### Modelo e medidas

![Modelo semântico - relacionamentos](Modelo%20Sem%C3%A2ntico/MD_RETAIL_ANALYTICS.png)

![Modelo semântico - medidas](Modelo%20Sem%C3%A2ntico/MD_RETAIL_ANALYTICS_MEDIDAS.png)

![Modelo semântico - ontologia](Modelo%20Sem%C3%A2ntico/MD_RETAIL_ANALYTICS_ONTOLOGIA.png)

### Indicadores DAX

**Financeiro**
- Receita Líquida
- Lucro
- Margem %

**Comercial**
- Pedidos
- Ticket Médio
- Itens Vendidos

**Clientes**
- Clientes Ativos

As métricas de receita e lucro consideram pedidos com status `COMPLETED`. Pedidos cancelados e devolvidos permanecem disponíveis para análise operacional, mas não são tratados como receita realizada, pois o conjunto de dados não contém o detalhamento transacional necessário para contabilizar devoluções como lançamentos negativos.

### Relatório

O relatório contempla duas páginas:

- **Visão Executiva:** indicadores, evolução da receita e análises por canal, categoria e região.
- **Análise Comercial:** ranking de produtos, lucro por loja, evolução dos pedidos, clientes por estado e detalhamento de vendas.

[**Abrir relatório Power BI (PDF)**](Report/REL_RETAIL_ANALYTICS.pdf)

---

## 6. Bases de dados

Os arquivos CSV da pasta [`Bases/`](Bases/) são **fictícios**, criados exclusivamente para este projeto. Foram preparados com inconsistências intencionais para permitir a demonstração das regras de qualidade de dados.

As fontes são:

- `customers.csv`
- `products.csv`
- `stores.csv`
- `orders.csv`
- `order_items.csv`

Os dados de origem não devem ser corrigidos manualmente: a proposta é preservar a entrada na Bronze e aplicar os tratamentos nas camadas seguintes.

---

## 7. Vídeo explicativo

O repositório inclui uma gravação demonstrativa do projeto:

[**Assistir ao vídeo — Projeto ponta a ponta no Microsoft Fabric**](Vídeo%20explicativo/Projeto%20ponta%20a%20ponta%20no%20Microsoft%20Fabric.mp4)

---

## 8. Estrutura do repositório

```text
microsoft-fabric-retail-analytics/
├── Arquitetura e Documentação/
├── Bases/
├── Data Flow/
├── Data Pipeline/
├── Lakehouse/
├── Modelo Semântico/
├── Notebooks/
├── Report/
├── Vídeo explicativo/
└── Warehouse/
```

Cada pasta reúne os artefatos técnicos e as evidências visuais da respectiva etapa.

---

## 9. Regras de negócio e observações

- Os dados são fictícios e destinados à demonstração técnica.
- A camada Bronze preserva os dados recebidos.
- A Silver separa dados válidos e registros em quarentena.
- A fato Gold possui granularidade por item de pedido.
- Indicadores financeiros consideram somente pedidos `COMPLETED`.
- O pipeline representa um desenho de orquestração não executado.
- O Dataflow Gen2 demonstra uma transformação complementar e não substitui a dimensão oficial do Warehouse.

---

## 10. Possíveis evoluções

Como próximos passos para aproximar a solução de um ambiente produtivo:

- Implementar cargas incrementais e idempotentes.
- Orquestrar todas as etapas Silver e Gold no pipeline.
- Implementar logging persistente e auditoria de execução.
- Configurar retentativas, alertas e monitoramento.
- Automatizar atualização do modelo semântico.
- Evoluir os controles e indicadores de Data Quality.

---

**Projeto desenvolvido como demonstração prática de competências em Microsoft Fabric, Data Engineering, Data Quality, Data Warehouse e Business Intelligence.**
