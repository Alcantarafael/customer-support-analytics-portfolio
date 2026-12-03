# Catálogo de métricas Power BI / Power BI metric catalog

## Escopo e limites

Este catálogo transcreve os rótulos legíveis nas capturas de tela enviadas pelo autor. **Não é o inventário completo do modelo**: a extração técnica registra 202 declarações DAX, que ainda precisam ser reconciliadas com os nomes mostrados na interface. Um rótulo visível não comprova fórmula, uso, estado ativo ou aprovação como regra de negócio.

This catalog transcribes the readable labels in screenshots supplied by the author. **It is not the full model inventory**: the technical extract records 202 DAX declarations, which still need to be reconciled with the names shown in the interface. A visible label does not prove its formula, usage, active status, or approval as a business definition.

## Medidas de atendimento (full)

- `% CSAT`
- `% CSAT Positivo Estrelas`
- `% CSAT Positivo nota texto`
- `% CSAT Positivo satisfação`
- `% Participação dos Chats`
- `% Resolução`
- `Qtd Avaliações Positivas CSAT`
- `Qtd chats distintos`
- `Qtd CSAT Positivo Estrelas`
- `Qtd CSAT Positivo nota texto`
- `Qtd CSAT Positivo satisfação`
- `Qtd Respondentes CSAT`
- `Qtd Respondentes Resolução`
- `Qtd threads distintos`
- `Qtd TPR Zero`
- `Teste CSAT Avaliações`
- `Teste CSAT Elegíveis`
- `TMA Mediano (seg)`
- `TMA Médio (HH:MM:SS)`
- `TMA Médio (seg)`
- `TPR Mediano (seg)`
- `TPR Médio (seg)`

## Medidas de atendimento (human x bot)

- `% Chats Encerrados pelo Bot`
- `% Chats Encerrados por Humano`
- `% Chats Encerrados sem Atendimento`
- `% Chats Transferidos do Bot para Hu…` — rótulo cortado na captura.
- `Qtd Chat Transferidos do Bot`
- `Qtd Chats Classificados`
- `Qtd Chats Encerrados pelo Bot`
- `Qtd Chats Encerrados por Humano`
- `Qtd Chats Encerrados sem atendimento`

## Itens que precisam de classificação

- `Coluna 1` aparece nos dois grupos da captura. Seu papel não está claro; não foi classificada como KPI.
- `Teste CSAT Avaliações` e `Teste CSAT Elegíveis` têm “Teste” no nome. Trate-as como candidatas a medidas de teste até confirmar o uso no modelo e no relatório.
- Há variantes de CSAT por estrelas, texto e satisfação. A captura não informa se usam a mesma população, filtros ou denominadores.
- A análise do projeto separou respostas por estrelas, respostas textuais e satisfação, além da população elegível. Elegibilidade, resposta e avaliação positiva são etapas diferentes; seus denominadores não devem ser misturados sem uma regra explícita. Nenhuma resposta ou comentário real é publicado.
- Para CSAT, resolução, TMA, TPR, encerramentos e transferências, a fórmula e a população elegível precisam ser reconciliadas com o DAX antes de atribuir uma definição.
- Média e mediana de TMA/TPR aparecem separadamente; preserve a unidade e a conversão de formato ao comparar os resultados.
- A simultaneidade não aparece como métrica concluída: o trabalho não foi finalizado antes do encerramento da empresa.

## English guidance

Keep the original Portuguese labels as model identifiers. The notes above describe only what can be seen in the screenshots. Before presenting a metric as a KPI, reconcile its DAX definition, grain, filters, numerator, denominator, treatment of invalid or missing records, unit, and report usage. Keep test/helper fields out of executive views until classified.

The project analysis separated star ratings, text responses, satisfaction, and the eligible population. Eligibility, response, and positive evaluation are distinct stages; their denominators should not be combined without an explicit rule. No real response text or comment is published.
