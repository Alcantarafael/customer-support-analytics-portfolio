# Validação sintética / Synthetic validation

**Escopo:** fixture inteiramente sintética. Nenhum registro empresarial, conexão ao PostgreSQL ou arquivo PBIP/PBIX é usado nesta demonstração.

## Português

### Power Query (M)

- A transformação M foi executada no Power Query Editor sobre uma fixture sintética de 12 linhas e oito colunas de entrada.
- A prévia não reportou erros de sintaxe e apresentou 17 colunas, incluindo nove colunas derivadas de data/hora.

### DAX

- A demonstração contém 16 medidas DAX sintéticas. Uma avaliação anterior no Power BI Desktop identificou quatro fórmulas segmentadas que precisavam respeitar o tipo de atendimento; elas foram reescritas no exemplo.
- As quatro fórmulas corrigidas (`DC Resp. CSAT`, `DC Satisfeitos CSAT`, `DC Resp. Resolução` e `DC Resolvidos`) foram compiladas e avaliadas no Power BI Desktop em um PBIX local composto somente pela fixture sintética e pela dimensão `dAtendimento`. Uma tabela por tipo mostrou os mesmos denominadores, numeradores e taxas da aritmética independente abaixo.
- O PBIX local foi salvo para continuidade, mas permanece fora do pacote público; este pacote não distribui PBIX/PBIP. A validação demonstra o comportamento das fórmulas no modelo sintético, não valida as medidas originais nem regras de negócio de produção.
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
- The four corrected formulas (`DC Resp. CSAT`, `DC Satisfeitos CSAT`, `DC Resp. Resolução`, and `DC Resolvidos`) were compiled and evaluated in Power BI Desktop in a local PBIX containing only the synthetic fixture and the `dAtendimento` dimension. A by-type table showed the same denominators, numerators, and rates as the independent arithmetic below.
- The local PBIX was saved for continuation but remains outside the public package; this package does not distribute PBIX/PBIP files. The check demonstrates formula behavior in the synthetic model; it does not validate the original measures or production business rules.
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

