# Customer Support Analytics — portfólio

[English](README.md)

Projeto de engenharia analítica para demonstrar organização de dados de atendimento e visualização de indicadores operacionais.

## O que este portfólio contém

- Painéis HTML autocontidos em português e inglês com dados agregados sintéticos.
- Um diagrama conceitual da arquitetura, com a composição geral dos schemas.
- Mapa de dependências inferidas e resumo do inventário do Power BI.
- Catálogo dos rótulos de métricas vistos nas capturas, com limites de interpretação.
- Síntese dos aprendizados, sugestões de dashboards e próximos passos.
- Uma fixture sintética com transformação Power Query, medidas DAX de demonstração e verificador estático.
- Documentação de validação, escopo, limitações e segurança.

[Abrir o painel demonstrativo sintético](powerbi/dashboard-synthetic.html).
O painel também está disponível em [inglês](powerbi/dashboard-synthetic.en.html).

Veja a [arquitetura detalhada](docs/architecture.md) e o [modelo vazio de dicionário de dados](docs/data-dictionary-template.md).
Consulte também o [mapa de dependências](docs/dependencies.md), o [inventário do Power BI](docs/powerbi-inventory.md) e a [validação sintética](docs/synthetic-validation.md).
Veja o [catálogo de métricas](docs/metric-catalog.md) e os [insights e próximos passos](docs/project-insights-and-roadmap.md).
Os arquivos de transformação, medidas demonstrativas e fixture estão descritos em [powerbi/synthetic](powerbi/synthetic/README.md).

O painel é uma demonstração, não uma reprodução fiel do relatório empresarial nem uma fotografia de resultados de produção. As regras exibidas são ilustrativas e ainda não estão aprovadas como definições de negócio.

## Arquitetura conceitual

```mermaid
flowchart LR
    S[Fontes de atendimento] --> P[(PostgreSQL)]
    P --> N[Camada normalizada]
    N --> A[Camada analítica]
    A --> B[Power BI]
```

## Limites desta versão

- O pacote usa exemplos e agregados sintéticos; não contém registros empresariais nem nomes reais de clientes, analistas ou organizações.
- SQL de origem, catálogo detalhado, extratos completos DAX/M e arquivos PBIP/PBIX foram excluídos.
- O painel usa agregados sintéticos; os arquivos CSV e os exemplos DAX/M usam somente a fixture sintética.
- As quatro medidas segmentadas corrigidas foram compiladas e avaliadas no Power BI Desktop usando somente a fixture sintética; os resultados por tipo coincidiram com a aritmética independente. O arquivo PBIX local não faz parte desta publicação.
- A simultaneidade não foi concluída antes do encerramento da empresa.
- O escopo público está limitado aos materiais sintéticos e conceituais deste repositório. As regras exibidas são ilustrativas, não definições de negócio aprovadas.

Consulte [`docs/security-and-scope.md`](docs/security-and-scope.md) e [`docs/technical-status.md`](docs/technical-status.md) antes de compartilhar.

