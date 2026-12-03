# Arquitetura / Architecture

## Português

### Componentes confirmados

- PostgreSQL como fonte de dados.
- Schema `livechat`: 8 tabelas e 5 views.
- Schema `pbi`: 3 tabelas dimensionais e 19 views.
- Power BI como ferramenta de visualização.

```mermaid
flowchart LR
    PostgreSQL[(PostgreSQL)] --> Livechat[livechat<br/>8 tabelas · 5 views]
    PostgreSQL --> Pbi[pbi<br/>3 tabelas dimensionais · 19 views]
    Livechat --> PowerBI[Power BI]
    Pbi --> PowerBI
```

O diagrama mostra os componentes e suas relações em alto nível. A extração preservada contém somente DDL, sem registros. As 24 views não foram executadas nesta validação; portanto, o diagrama não comprova comportamento em produção nem apresenta a ordem completa de transformação.

## English

### Confirmed components

- PostgreSQL as the data source.
- `livechat` schema: 8 tables and 5 views.
- `pbi` schema: 3 dimensional tables and 19 views.
- Power BI as the visualization tool.

```mermaid
flowchart LR
    PostgreSQL[(PostgreSQL)] --> Livechat[livechat<br/>8 tables · 5 views]
    PostgreSQL --> Pbi[pbi<br/>3 dimensional tables · 19 views]
    Livechat --> PowerBI[Power BI]
    Pbi --> PowerBI
```

The diagram shows high-level components and relationships. The preserved extraction contains DDL only, with no records. The 24 views were not executed during this validation; therefore, the diagram does not prove production behavior or show the complete transformation order.
