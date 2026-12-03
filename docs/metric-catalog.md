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

## English version

### Scope and limits

This catalog transcribes labels readable in the screenshots supplied by the author. **It is not the full model inventory**: the technical extract contains 202 DAX declarations that still need to be reconciled with the names shown in the interface. A visible label does not confirm its formula, use, active status, or approval as a business rule.

The original Portuguese labels are preserved as Power BI identifiers. English descriptions below are explanations only; they do not rename measures in the model.

### Service measures (full)

| Power BI label (Portuguese) | English meaning |
|---|---|
| `% CSAT` | CSAT percentage |
| `% CSAT Positivo Estrelas` | Positive star-rating CSAT percentage |
| `% CSAT Positivo nota texto` | Positive text-rating CSAT percentage |
| `% CSAT Positivo satisfação` | Positive satisfaction CSAT percentage |
| `% Participação dos Chats` | Chat share |
| `% Resolução` | Resolution rate |
| `Qtd Avaliações Positivas CSAT` | Positive CSAT evaluation count |
| `Qtd chats distintos` | Distinct chat count |
| `Qtd CSAT Positivo Estrelas` | Positive star-rating CSAT count |
| `Qtd CSAT Positivo nota texto` | Positive text-rating CSAT count |
| `Qtd CSAT Positivo satisfação` | Positive satisfaction CSAT count |
| `Qtd Respondentes CSAT` | CSAT respondent count |
| `Qtd Respondentes Resolução` | Resolution respondent count |
| `Qtd threads distintos` | Distinct thread count |
| `Qtd TPR Zero` | Zero-TPR count |
| `Teste CSAT Avaliações` | CSAT evaluation test |
| `Teste CSAT Elegíveis` | Eligible CSAT test |
| `TMA Mediano (seg)` | Median average handling time (seconds) |
| `TMA Médio (HH:MM:SS)` | Average handling time (HH:MM:SS) |
| `TMA Médio (seg)` | Average handling time (seconds) |
| `TPR Mediano (seg)` | Median TPR (seconds) |
| `TPR Médio (seg)` | Average TPR (seconds) |

### Human vs. BOT service measures

| Power BI label (Portuguese) | English meaning |
|---|---|
| `% Chats Encerrados pelo Bot` | Percentage of chats closed by BOT |
| `% Chats Encerrados por Humano` | Percentage of chats closed by a human |
| `% Chats Encerrados sem Atendimento` | Percentage of chats closed without service |
| `% Chats Transferidos do Bot para Hu…` | Percentage of chats transferred from BOT to a human; label is truncated in the screenshot |
| `Qtd Chat Transferidos do Bot` | Count of chats transferred from BOT |
| `Qtd Chats Classificados` | Classified chat count |
| `Qtd Chats Encerrados pelo Bot` | Chat count closed by BOT |
| `Qtd Chats Encerrados por Humano` | Chat count closed by a human |
| `Qtd Chats Encerrados sem atendimento` | Chat count closed without service |

### Items that still need classification

- `Coluna 1` appears in both screenshot groups. Its role is unclear, so it is not classified as a KPI.
- `Teste CSAT Avaliações` and `Teste CSAT Elegíveis` include “Teste” (test) in their names. Treat them as candidate test measures until their use in the model and report is confirmed.
- The screenshots show CSAT variants for star ratings, text, and satisfaction. They do not show whether the measures use the same population, filters, or denominators.
- The project analysis separated star ratings, text responses, satisfaction, and the eligible population. Eligibility, response, and positive evaluation are distinct stages; do not combine their denominators without an explicit rule. No real response or comment is published.
- Before defining CSAT, resolution, TMA, TPR, closure, or transfer metrics, reconcile the DAX formula and eligible population.
- Average and median TMA/TPR appear separately. Preserve units and formatting conversions when comparing them.
- Concurrency is not a completed metric: the work was left unfinished when the company closed.

Before presenting any measure as a KPI, reconcile its DAX definition, grain, filters, numerator, denominator, treatment of invalid or missing records, unit, and report usage. Keep test/helper fields out of executive views until classified.
