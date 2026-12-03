# Status técnico / Technical status

**Atualizado:** 2026-12-03

## Português

- A extração PostgreSQL preservada é DDL-only: 11 tabelas e 24 views dos dois schemas de origem, sem linhas exportadas.
- O extrato local e o TMDL contêm 202 declarações DAX. 201 nomes coincidem e uma declaração de cada lado fica sem par. Entre os nomes correspondentes, 184 fórmulas são textualmente iguais após normalização de espaços/comentários e 17 diferem somente em literais; mascarando literais, as estruturas coincidem. É uma comparação estática, não compilação, e não classifica as medidas como ativas, testes ou rascunhos.
- O extrato M contém sete expressões de nível superior, correspondentes em quantidade às seis partições e uma expressão compartilhada do TMDL. Os sete corpos coincidem após normalização de espaços/comentários, preservando literais. O extrato não identifica o nome associado a cada corpo e não foi compilado integralmente.
- A fixture sintética tem 12 linhas e duas linhas de dimensão. O verificador estático passou em 2026-12-03.
- Quatro medidas segmentadas da demonstração foram corrigidas, mas não puderam ser recompiladas no mecanismo DAX nesta sessão. A aritmética documentada é expectativa independente da fixture, não saída dessas fórmulas corrigidas.
- Não houve execução das 24 views nem testes de qualidade sobre registros do PostgreSQL.
- A simultaneidade permanece em desenvolvimento.

## English

- The preserved PostgreSQL extraction is DDL-only: 11 tables and 24 views across the two source schemas, with no rows exported.
- The local extract and TMDL each contain 202 DAX declarations. 201 names match, with one unmatched declaration on each side. Among matching names, 184 formulas are text-identical after whitespace/comment normalization and 17 differ only in literals; masking literals makes their structures match. This is static comparison, not compilation, and does not classify measures as active, tests, or drafts.
- The M extract contains seven top-level expressions, matching six TMDL partitions and one shared expression. All seven code bodies match after whitespace/comment normalization, preserving literals. The extract does not identify the name associated with each body and was not compiled in full.
- The synthetic fixture has 12 rows and two dimension rows. The static validator passed on 2026-12-03.
- Four segmented demo measures were corrected but could not be recompiled in the DAX engine during this session. Documented arithmetic is an independent fixture expectation, not output from those corrected formulas.
- The 24 views were not executed and no record-level PostgreSQL quality checks were run.
- Concurrency remains in development.
