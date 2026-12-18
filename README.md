# Microsoft Fabric | Retail Analytics
### End-to-End Data Engineering & Business Intelligence Project

Uma solução analítica de ponta a ponta desenvolvida com **Microsoft Fabric**, integrando engenharia de dados, qualidade, modelagem dimensional, Data Warehouse e Business Intelligence.

O projeto simula um cenário de varejo omnichannel, transformando dados operacionais em informações estruturadas para análise comercial, financeira e executiva.

---

## 1. Visão geral

O objetivo foi construir uma arquitetura analítica utilizando a abordagem **Medallion Architecture (Bronze, Silver e Gold)**, contemplando ingestão, transformação, validação, armazenamento e consumo dos dados.

A solução foi desenvolvida para demonstrar práticas de:

- Data Engineering com PySpark e SQL.
- Data Quality e tratamento de dados inválidos.
- Lakehouse e Delta Tables.
- Data Warehouse e modelagem dimensional.
- Orquestração com Data Pipeline.
- Transformações low-code com Dataflow Gen2.
- Modelagem semântica e indicadores com DAX.
- Visualização analítica com Power BI.

## 2. Arquitetura da solução

A arquitetura foi organizada em três camadas:

**Bronze — Ingestão**
- Recepção dos arquivos CSV de origem.
- Preservação dos dados originais.
- Armazenamento em tabelas Delta no Lakehouse.

**Silver — Qualidade e transformação**
- Padronização e limpeza dos dados.
- Tratamento de duplicidades.
- Validação de chaves e integridade referencial.
- Identificação de registros inválidos.
- Separação de registros em quarentena.
- Enriquecimento dos dados com métricas financeiras.

**Gold — Camada analítica**
- Construção de dimensões e tabela fato.
- Modelagem dimensional Star Schema.
- Criação de views SQL para análise.
- Disponibilização dos dados para o modelo semântico.

## 3. Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| Microsoft Fabric | Plataforma analítica integrada |
| Lakehouse | Armazenamento e processamento |
| PySpark / Python | Engenharia e transformação |
| Delta Lake | Armazenamento em formato Delta |
| Data Warehouse | Camada analítica estruturada |
| SQL | Modelagem, consultas e validações |
| Dataflow Gen2 | Transformações com Power Query |
| Data Pipeline | Desenho da orquestração |
| Power BI | Visualização e análise |
| DAX | Indicadores e medidas analíticas |

## 4. Resultados da engenharia de dados

### Camada Bronze

| Tabela | Registros |
|---|---:|
| bronze_customers | 610 |
| bronze_products | 155 |
| bronze_stores | 30 |
| bronze_orders | 4.220 |
| bronze_order_items | 10.614 |

### Camada Silver

| Tabela | Registros válidos |
|---|---:|
| silver_customers | 588 |
| silver_products | 146 |
| silver_stores | 30 |
| silver_orders | 3.609 |
| silver_order_items | 8.195 |
| **Total** | **12.568** |

**Registros direcionados para quarentena:** 2.996.

Os registros inválidos foram segregados para preservar a qualidade da camada analítica, contemplando problemas de integridade, datas, duplicidades e inconsistências nos dados.

### Camada Gold

- 4 dimensões: cliente, produto, loja e data.
- 1 tabela fato: `fact_sales`.
- 8.195 registros na tabela fato.
- 5 views SQL para apoiar análises comerciais e financeiras.

## 5. Modelagem dimensional

Foi implementado um modelo Star Schema com relacionamento entre a tabela fato e as dimensões:

- `dim_customer`
- `dim_product`
- `dim_store`
- `dim_date`
- `fact_sales`

A granularidade da tabela fato é de um registro por item de pedido.

## 6. Indicadores e regras de negócio

Foram desenvolvidas medidas DAX para análise de desempenho:

**Financeiro**
- Receita Líquida.
- Lucro.
- Margem %.

**Comercial**
- Pedidos.
- Ticket Médio.
- Itens Vendidos.

**Clientes**
- Clientes Ativos.

As métricas financeiras consideram pedidos com status `COMPLETED`, evitando contabilizar pedidos cancelados ou devolvidos como receita realizada.

## 7. Data Quality

A camada Silver contempla controles de qualidade, incluindo:

- Identificação e tratamento de duplicidades.
- Validação de campos obrigatórios.
- Verificação de integridade referencial.
- Identificação de valores inválidos.
- Segregação de registros em quarentena.
- Validação dos resultados após transformação.

## 8. Dataflow Gen2 e Pipeline

**Dataflow Gen2**

Foi desenvolvido um fluxo demonstrativo para transformação e padronização de dados de clientes, utilizando Power Query e destino em Lakehouse.

**Data Pipeline**

Foi configurado um desenho de orquestração contemplando atividades de ingestão, transformação, processamento SQL, validação, atualização semântica e caminhos de falha.

> Observação: o Pipeline foi estruturado como demonstração arquitetural e visual. Não foi executado nem agendado. A configuração operacional completa, incluindo credenciais, atividades de execução e monitoramento, permanece como evolução futura.

## 9. Relatórios Power BI

O relatório foi organizado em duas páginas:

**Visão Executiva**
- Indicadores financeiros e comerciais.
- Evolução da receita.
- Análise por canal, categoria e região.
- Filtros de período e dimensões comerciais.

**Análise Comercial**
- Ranking dos produtos.
- Lucro por loja.
- Evolução dos pedidos.
- Análise de clientes por estado.
- Detalhamento das vendas.

## 10. Estrutura do repositório

```text
microsoft-fabric-retail-analytics/
│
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

O repositório disponibiliza os artefatos técnicos, scripts, arquivos de dados fictícios, documentação e evidências da implementação.

## 11. Documentação e evidências

Consulte a pasta **Arquitetura e Documentação** para acessar:

- Diagrama da arquitetura Microsoft Fabric.
- Documentação técnica do projeto.

As demais pastas apresentam os objetos e artefatos de cada camada da solução.

## 12. Escopo e evolução

Este projeto demonstra a implementação técnica de uma plataforma analítica utilizando Microsoft Fabric.

Como possíveis evoluções, estão previstas:

- Implementação de cargas incrementais e idempotentes.
- Orquestração operacional completa.
- Monitoramento e logging de execução.
- Configuração de alertas e tratamento automatizado de falhas.
- Evolução dos controles de Data Quality.
- Publicação e atualização automatizada do modelo semântico.

---

**Projeto desenvolvido para demonstração de conhecimentos em Data Engineering, Data Quality, Data Warehouse, Microsoft Fabric e Business Intelligence.**
