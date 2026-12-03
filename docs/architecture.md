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

O diagrama mostra os componentes e suas relações em alto nível. A extração preservada contém somente DDL, sem registros. Segundo relato do autor, as 24 views foram executadas e validadas durante o trabalho original; esta revisão não as reexecutou nem inclui os resultados individuais.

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

The diagram shows high-level components and relationships. The preserved extraction contains DDL only, with no records. According to the author, all 24 views were executed and validated during the original work; this review did not rerun them or include individual results.
