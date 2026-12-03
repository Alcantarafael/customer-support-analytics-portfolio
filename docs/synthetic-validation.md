# Validação sintética / Synthetic validation

**Escopo:** fixture inteiramente sintética. Nenhum registro empresarial, conexão ao PostgreSQL ou arquivo PBIP/PBIX é usado nesta demonstração.

## Português

### Power Query (M)

- A transformação M foi executada no Power Query Editor sobre uma fixture sintética de 12 linhas e oito colunas de entrada.
- A prévia não reportou erros de sintaxe e apresentou 17 colunas, incluindo nove colunas derivadas de data/hora.

### DAX

- A demonstração contém 16 medidas DAX sintéticas. Uma avaliação anterior no Power BI Desktop identificou quatro fórmulas segmentadas que precisavam respeitar o tipo de atendimento; elas foram reescritas no exemplo.
- As quatro fórmulas corrigidas ainda não foram recompiladas e avaliadas pelo mecanismo DAX. Os resultados abaixo são expectativas calculadas independentemente a partir da fixture, não resultados do mecanismo para essas fórmulas corrigidas.
- As regras são apenas exemplos de comportamento codificado no modelo sintético. Não são definições de negócio aprovadas nem afirmações sobre resultados de produção.

| Tipo sintético | Chats | Respostas CSAT válidas | Satisfeitos | Respostas de resolução | Resolvidos | CSAT codificado | Resolução codificada |
|---|---:|---:|---:|---:|---:|---:|---:|
| Humano | 7 | 5 | 4 | 5 | 3 | 80,00% | 60,00% |
| BOT | 5 | 4 | 2 | 4 | 3 | 50,00% | 75,00% |

### Totais da fixture

| Indicador sintético | Resultado |
|---|---:|
| Chats | 12 |
| Atendimentos humanos / BOT | 7 / 5 |
| Participação BOT | 41,67% |
| Dias com dados / média diária | 4 / 3,00 |
| Respostas CSAT válidas / satisfeitos | 9 / 6 |
| Participação de satisfeitos nas respostas válidas | 66,67% |
| Taxa de resposta CSAT na fixture | 75,00% |
| Respostas de resolução / resolvidos | 9 / 6 |
| Resolução codificada na fixture | 66,67% |

Os arquivos de dados, transformação e medidas estão em [`powerbi/synthetic/`](../powerbi/synthetic/). O verificador PowerShell faz checagens estáticas e cálculos independentes; ele não compila nem executa DAX. A simultaneidade não foi concluída antes do encerramento da empresa.

## English

### Scope

This is an entirely synthetic fixture. The demo uses no enterprise records, PostgreSQL connection, or PBIP/PBIX file.

### Power Query (M)

- The M transformation was run in Power Query Editor against a synthetic fixture with 12 rows and eight input columns.
- The preview reported no syntax errors and showed 17 columns, including nine date/time-derived columns.

### DAX

- The demo contains 16 synthetic DAX measures. An earlier Power BI Desktop evaluation identified four segmented formulas that needed to respect service type; they were rewritten in the example.
- The four corrected formulas have not yet been recompiled and evaluated by the DAX engine. The results below are expectations calculated independently from the fixture, not engine output for those corrected formulas.
- These rules only illustrate coded behavior in the synthetic model. They are not approved business definitions or claims about production results.

| Synthetic type | Chats | Valid CSAT responses | Satisfied | Resolution answers | Resolved | Coded CSAT share | Coded resolution rate |
|---|---:|---:|---:|---:|---:|---:|---:|
| Human | 7 | 5 | 4 | 5 | 3 | 80.00% | 60.00% |
| BOT | 5 | 4 | 2 | 4 | 3 | 50.00% | 75.00% |

### Fixture totals

| Synthetic indicator | Result |
|---|---:|
| Chats | 12 |
| Human / BOT cases | 7 / 5 |
| BOT share | 41.67% |
| Days with data / daily average | 4 / 3.00 |
| Valid CSAT responses / satisfied | 9 / 6 |
| Satisfied share of valid responses | 66.67% |
| CSAT response rate in fixture | 75.00% |
| Resolution answers / resolved | 9 / 6 |
| Coded resolution rate in fixture | 66.67% |

Data, transformation, and measure files are in [`powerbi/synthetic/`](../powerbi/synthetic/). The PowerShell validator performs static checks and independent arithmetic; it does not compile or execute DAX. Concurrency was not completed before the company closed.
